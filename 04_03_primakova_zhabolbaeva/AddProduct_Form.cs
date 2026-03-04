using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.Windows.Forms;

namespace _04._03Praktika
{
    public partial class AddProduct_Form : Form
    {
        public event EventHandler ProductAdded;

        public AddProduct_Form()
        {
            InitializeComponent();
            LoadReferenceData();
            SetDefaultValues();
        }

        private void SetDefaultValues()
        {
            textBox1.Text = "шт";
            textBox1.Enabled = false;
        }

        private void LoadReferenceData()
        {
            try
            {
                var conn = DB.getInstance().getConnection();
                DB.getInstance().OpenConnection();

                
                string articleQuery = "SELECT idCompound, Article1 FROM Compound";
                MySqlDataAdapter articleAdapter = new MySqlDataAdapter(articleQuery, conn);
                DataTable article = new DataTable();
                articleAdapter.Fill(article);
                comboBox1.DataSource = article;
                comboBox1.DisplayMember = "Article1";
                comboBox1.ValueMember = "idCompound";

                
                string nameQuery = "SELECT idNameProduct, Name FROM NameProduct";
                MySqlDataAdapter nameAdapter = new MySqlDataAdapter(nameQuery, conn);
                DataTable name = new DataTable();
                nameAdapter.Fill(name);
                comboBox2.DataSource = name;
                comboBox2.DisplayMember = "Name";        
                comboBox2.ValueMember = "idNameProduct"; 

                string supplierQuery = "SELECT idSupplier, Supplier FROM Supplier";
                MySqlDataAdapter supplierAdapter = new MySqlDataAdapter(supplierQuery, conn);
                DataTable suppliers = new DataTable();
                supplierAdapter.Fill(suppliers);
                comboBox4.DataSource = suppliers;
                comboBox4.DisplayMember = "Supplier";
                comboBox4.ValueMember = "idSupplier";

                string categoryQuery = "SELECT idCategoryProduct, Category FROM CategoryProduct";
                MySqlDataAdapter categoryAdapter = new MySqlDataAdapter(categoryQuery, conn);
                DataTable categories = new DataTable();
                categoryAdapter.Fill(categories);
                comboBox5.DataSource = categories;
                comboBox5.DisplayMember = "Category";
                comboBox5.ValueMember = "idCategoryProduct";

                string manufacturerQuery = "SELECT idManufacturer, Manufacturer FROM Manufacturer";
                MySqlDataAdapter manufacturerAdapter = new MySqlDataAdapter(manufacturerQuery, conn);
                DataTable manufacturers = new DataTable();
                manufacturerAdapter.Fill(manufacturers);
                comboBox3.DataSource = manufacturers;
                comboBox3.DisplayMember = "Manufacturer";
                comboBox3.ValueMember = "idManufacturer";

                DB.getInstance().CloseConnection();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка при загрузке справочных данных: " + ex.Message);
            }
        }

        private void button1_Click(object sender, EventArgs e)
        {
            try
            {
                
                if (comboBox1.SelectedValue == null || comboBox2.SelectedValue == null ||
                    comboBox3.SelectedValue == null || comboBox4.SelectedValue == null ||
                    comboBox5.SelectedValue == null ||
                    string.IsNullOrWhiteSpace(textBox2.Text) ||  
                    string.IsNullOrWhiteSpace(textBox3.Text) ||   
                    string.IsNullOrWhiteSpace(textBox4.Text) ||   
                    string.IsNullOrWhiteSpace(textBox5.Text))     
                {
                    MessageBox.Show("Пожалуйста, заполните все обязательные поля!", "Ошибка",
                        MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }

               
                if (!decimal.TryParse(textBox4.Text, out decimal price) || price <= 0)
                {
                    MessageBox.Show("Введите корректную цену (положительное число)!", "Ошибка",
                        MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }

                if (!int.TryParse(textBox5.Text, out int quantity) || quantity < 0)
                {
                    MessageBox.Show("Введите корректное количество (неотрицательное число)!", "Ошибка",
                        MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }

                
                int discount = string.IsNullOrWhiteSpace(textBox7.Text) ? 0 :
                    int.TryParse(textBox7.Text, out int disc) ? disc : 0;

                if (discount < 0 || discount > 100)
                {
                    MessageBox.Show("Скидка должна быть в диапазоне от 0 до 100%!", "Ошибка",
                        MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }

                var conn = DB.getInstance().getConnection();
                DB.getInstance().OpenConnection();

                
                string insertProductQuery = @"INSERT INTO Product (
                        ArticleID, 
                        NameID, 
                        Unit, 
                        Price,
                        Size,
                        ManufakturerID,      
                        SupplierID, 
                        CategoryID, 
                        Discount, 
                        Quantity, 
                        Description, 
                        Photo
                    ) VALUES (
                        @ArticleID, 
                        @NameID,              
                        @Unit, 
                        @Price,
                        @Size,
                        @ManufakturerID,      
                        @SupplierID, 
                        @CategoryID, 
                        @Discount, 
                        @Quantity, 
                        @Description, 
                        @Photo
                    )";

                using (MySqlCommand productCmd = new MySqlCommand(insertProductQuery, conn))
                {
                    
                    productCmd.Parameters.AddWithValue("@ArticleID", comboBox1.SelectedValue);
                    productCmd.Parameters.AddWithValue("@NameID", comboBox2.SelectedValue);
                    productCmd.Parameters.AddWithValue("@Unit", "шт");
                    productCmd.Parameters.AddWithValue("@Price", price);
                    productCmd.Parameters.AddWithValue("@Size", textBox3.Text.Trim());
                    productCmd.Parameters.AddWithValue("@ManufakturerID", comboBox3.SelectedValue);
                    productCmd.Parameters.AddWithValue("@SupplierID", comboBox4.SelectedValue);
                    productCmd.Parameters.AddWithValue("@CategoryID", comboBox5.SelectedValue);
                    productCmd.Parameters.AddWithValue("@Discount", discount);
                    productCmd.Parameters.AddWithValue("@Quantity", quantity);
                    productCmd.Parameters.AddWithValue("@Description",
                        string.IsNullOrWhiteSpace(textBox6.Text) ? "" : textBox6.Text);
                    productCmd.Parameters.AddWithValue("@Photo", "");

                    int result = productCmd.ExecuteNonQuery();

                    if (result > 0)
                    {
                        MessageBox.Show("Товар успешно добавлен!", "Успех",
                            MessageBoxButtons.OK, MessageBoxIcon.Information);

                        ProductAdded?.Invoke(this, EventArgs.Empty);
                        this.Close();
                    }
                    else
                    {
                        MessageBox.Show("Не удалось добавить товар!", "Ошибка",
                            MessageBoxButtons.OK, MessageBoxIcon.Error);
                    }
                }

                DB.getInstance().CloseConnection();
            }
            catch (MySqlException mysqlEx)
            {
                if (mysqlEx.Number == 1062)
                    MessageBox.Show("Товар с таким артикулом уже существует!", "Ошибка",
                        MessageBoxButtons.OK, MessageBoxIcon.Error);
                else
                    MessageBox.Show($"Ошибка базы данных: {mysqlEx.Message}\nКод ошибки: {mysqlEx.Number}", "Ошибка",
                        MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при добавлении товара: {ex.Message}", "Ошибка",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void AddProduct_Form_Load(object sender, EventArgs e)
        {

        }
    }
}