using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.Windows.Forms;

namespace _04._03Praktika
{
    public partial class Admin_Form : Form
    {
        private DataTable allProducts;

        public Admin_Form()
        {
            InitializeComponent();
            InitializeSortComboBox();
            Product_Load();
        }

        private void InitializeSortComboBox()
        {
           
            comboBox2.Items.Clear();
            comboBox2.Items.Add("Все товары");          
            comboBox2.Items.Add("По возрастанию цены"); 
            comboBox2.Items.Add("По убыванию цены");    

            
            comboBox2.SelectedIndex = 0; 
        }

        private void Product_Load()
        {
            try
            {
                var conn = DB.getInstance().getConnection();
                DB.getInstance().OpenConnection();

                string query = @"SELECT 
                        p.idProduct,
                        com.Article1 AS Артикул,
                        pn.Name AS Наименование,
                        p.Unit AS 'Ед. измерения',
                        p.Price AS Цена,
                        p.Size AS Размер,
                        m.Manufacturer AS Производитель,
                        s.Supplier AS Поставщик,
                        c.Category AS Категория,
                        p.Discount AS Скидка,
                        p.Quantity AS Количество,
                        p.Description AS Описание,
                        p.Photo AS Фото
                    FROM Product p
                    LEFT JOIN Compound com ON p.ArticleID = com.idCompound
                    LEFT JOIN CategoryProduct c ON p.CategoryID = c.idCategoryProduct
                    LEFT JOIN Manufacturer m ON p.ManufakturerID = m.idManufacturer
                    LEFT JOIN Supplier s ON p.SupplierID = s.idSupplier
                    LEFT JOIN NameProduct pn ON p.NameID = pn.idNameProduct";

                MySqlDataAdapter adapter = new MySqlDataAdapter(query, conn);
                allProducts = new DataTable();
                adapter.Fill(allProducts);


                LoadManufacturersToFilter();

               
                dataGridView1.DataSource = allProducts;

               
                if (dataGridView1.Columns["idProduct"] != null)
                    dataGridView1.Columns["idProduct"].Visible = false;

               
                UpdateRecordCount();

                DB.getInstance().CloseConnection();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка при загрузке данных: " + ex.Message);
            }
        }

        private void LoadManufacturersToFilter()
        {
            try
            {
                var conn = DB.getInstance().getConnection();
                DB.getInstance().OpenConnection();

                string query = "SELECT DISTINCT Manufacturer FROM Manufacturer ORDER BY Manufacturer";
                MySqlDataAdapter adapter = new MySqlDataAdapter(query, conn);
                DataTable manufacturers = new DataTable();
                adapter.Fill(manufacturers);

                
                comboBox1.Items.Clear();
                comboBox1.Items.Add("Все производители");

                foreach (DataRow row in manufacturers.Rows)
                {
                    comboBox1.Items.Add(row["Manufacturer"].ToString());
                }

                comboBox1.SelectedIndex = 0;

                DB.getInstance().CloseConnection();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка при загрузке производителей: " + ex.Message);
            }
        }

        private void ApplyFilters()
        {
            if (allProducts == null) return;

            string searchText = textBox1.Text?.ToLower() ?? "";
            string selectedManufacturer = comboBox1.SelectedItem?.ToString();
            string sortOrder = "";

           
            if (comboBox2.SelectedIndex == 1)
                sortOrder = "ASC";
            else if (comboBox2.SelectedIndex == 2)
                sortOrder = "DESC";

            
            DataView view = new DataView(allProducts);

            string filter = "";

            
            if (!string.IsNullOrWhiteSpace(searchText))
            {
                string searchFilter = "";
                foreach (DataColumn col in allProducts.Columns)
                {
                    if (col.ColumnName != "idProduct")
                    {
                        if (!string.IsNullOrEmpty(searchFilter))
                            searchFilter += " OR ";
                        searchFilter += $"CONVERT([{col.ColumnName}], 'System.String') LIKE '%{searchText}%'";
                    }
                }
                filter = searchFilter;
            }

           
            if (selectedManufacturer != null && selectedManufacturer != "Все производители")
            {
                if (!string.IsNullOrEmpty(filter))
                    filter += " AND ";
                filter += $"[Производитель] = '{selectedManufacturer}'";
            }

            view.RowFilter = filter;

            
            if (!string.IsNullOrEmpty(sortOrder))
            {
                view.Sort = $"Цена {sortOrder}";
            }

            dataGridView1.DataSource = view;

            
            if (dataGridView1.Columns["idProduct"] != null)
                dataGridView1.Columns["idProduct"].Visible = false;

           
            UpdateRecordCount();
        }

        private void UpdateRecordCount()
        {
            if (allProducts != null && dataGridView1.DataSource != null)
            {
                int shown = dataGridView1.Rows.Count;
                int total = allProducts.Rows.Count;
                label4.Text = $"Показано: {shown} из {total}";
            }
        }

        private void button1_Click(object sender, EventArgs e)
        {
            AddProduct_Form addForm = new AddProduct_Form();
            addForm.ProductAdded += (s, args) => Product_Load();
            addForm.ShowDialog();
        }

        private void button3_Click(object sender, EventArgs e)
        {
            if (dataGridView1.SelectedRows.Count > 0)
            {
                DataGridViewRow selectedRow = dataGridView1.SelectedRows[0];

                
                if (selectedRow.Cells["idProduct"].Value == null)
                {
                    MessageBox.Show("Ошибка при получении данных товара!", "Ошибка");
                    return;
                }

                int productId = Convert.ToInt32(selectedRow.Cells["idProduct"].Value);
                string productName = selectedRow.Cells["Наименование"].Value?.ToString() ?? "неизвестный товар";
                string article = selectedRow.Cells["Артикул"].Value?.ToString() ?? "неизвестный артикул";

                DialogResult result = MessageBox.Show(
                    $"Вы уверены, что хотите удалить товар?\n\n" +
                    $"Наименование: {productName}\n" +
                    $"Артикул: {article}",
                    "Подтверждение удаления",
                    MessageBoxButtons.YesNo,
                    MessageBoxIcon.Question,
                    MessageBoxDefaultButton.Button2);

                if (result == DialogResult.Yes)
                {
                    DeleteProduct(productId, productName);
                }
            }
            else
            {
                MessageBox.Show("Пожалуйста, выберите товар для удаления!", "Информация",
                    MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
        }

        private void DeleteProduct(int productId, string productName)
        {
            try
            {
                var conn = DB.getInstance().getConnection();
                DB.getInstance().OpenConnection();

               
                string getProductNameIdQuery = "SELECT NameID FROM Product WHERE idProduct = @ProductId";
                int productNameId;
                using (MySqlCommand getCmd = new MySqlCommand(getProductNameIdQuery, conn))
                {
                    getCmd.Parameters.AddWithValue("@ProductId", productId);
                    object result = getCmd.ExecuteScalar();

                    if (result == null || result == DBNull.Value)
                    {
                        MessageBox.Show("Товар не найден в базе данных!", "Ошибка");
                        return;
                    }
                    productNameId = Convert.ToInt32(result);
                }

                
                string deleteProductQuery = "DELETE FROM Product WHERE idProduct = @ProductId";
                using (MySqlCommand deleteCmd = new MySqlCommand(deleteProductQuery, conn))
                {
                    deleteCmd.Parameters.AddWithValue("@ProductId", productId);
                    int result = deleteCmd.ExecuteNonQuery();

                    if (result > 0)
                    {
                        
                        string checkUsageQuery = "SELECT COUNT(*) FROM Product WHERE NameID = @ProductNameID";
                        int usageCount;
                        using (MySqlCommand checkCmd = new MySqlCommand(checkUsageQuery, conn))
                        {
                            checkCmd.Parameters.AddWithValue("@ProductNameID", productNameId);
                            usageCount = Convert.ToInt32(checkCmd.ExecuteScalar());
                        }

                        
                        if (usageCount == 0)
                        {
                            string deleteProductNameQuery = "DELETE FROM NameProduct WHERE idNameProduct = @ProductNameID";
                            using (MySqlCommand deleteNameCmd = new MySqlCommand(deleteProductNameQuery, conn))
                            {
                                deleteNameCmd.Parameters.AddWithValue("@ProductNameID", productNameId);
                                deleteNameCmd.ExecuteNonQuery();
                            }
                        }

                        MessageBox.Show($"Товар \"{productName}\" успешно удален!", "Успех");
                        Product_Load();
                    }
                }
            }
            catch (MySqlException mysqlEx)
            {
                if (mysqlEx.Number == 1451) 
                {
                    MessageBox.Show("Невозможно удалить товар, так как он используется в других таблицах!", "Ошибка");
                }
                else
                {
                    MessageBox.Show($"Ошибка базы данных: {mysqlEx.Message}", "Ошибка");
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при удалении товара: {ex.Message}", "Ошибка");
            }
            finally
            {
                DB.getInstance().CloseConnection();
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            if (dataGridView1.SelectedRows.Count > 0)
            {
                int selectedProductId = Convert.ToInt32(dataGridView1.SelectedRows[0].Cells["idProduct"].Value);

                EditProduct_Form editForm = new EditProduct_Form(selectedProductId);

                
                editForm.ProductUpdated += (s, args) =>
                {
                    
                    Product_Load();
                };

                editForm.ShowDialog();
            }
            else
            {
                MessageBox.Show("Пожалуйста, выберите товар для редактирования!", "Информация",
                    MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
        }

        private void textBox1_TextChanged(object sender, EventArgs e)
        {
            ApplyFilters();
        }

        private void comboBox2_SelectedIndexChanged(object sender, EventArgs e)
        {
            ApplyFilters();
        }

        private void comboBox1_SelectedIndexChanged(object sender, EventArgs e)
        {
            ApplyFilters();
        }

        private void Admin_Form_Load(object sender, EventArgs e)
        {

        }
    }
}