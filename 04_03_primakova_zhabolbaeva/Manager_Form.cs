using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace _04._03Praktika
{
    public partial class Manager_Form : Form
    {
        private DataTable allProducts;
        public Manager_Form()
        {
            InitializeComponent();
            Product_Load();
        }

        private void Product_Load()
        {
            try
            {
                var conn = DB.getInstance().getConnection();
                DB.getInstance().OpenConnection();

                string query = @"SELECT 
                                com.Article1,
                                pn.Name,
                                p.Unit,
                                p.Price,
                                p.Size,
                                m.Manufacturer,
                                s.Supplier,
                                c.Category,
                                p.Discount,
                                p.Quantity,
                                p.Description,
                                p.Photo
                            FROM Product p
                            LEFT JOIN Compound com ON p.ArticleID = com.idCompound
                            LEFT JOIN CategoryProduct c ON p.CategoryID = c.idCategoryProduct
                            LEFT JOIN Manufacturer m ON p.ManufakturerID = m.idManufacturer
                            LEFT JOIN Supplier s ON p.SupplierID = s.idSupplier
                            LEFT JOIN NameProduct pn ON p.NameID = pn.idNameProduct";


                MySqlDataAdapter adapter = new MySqlDataAdapter(query, conn);
                allProducts = new DataTable();
                adapter.Fill(allProducts);

                dataGridView1.DataSource = allProducts;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка при загрузке данных: " + ex.Message);
            }
        }

        private void button1_Click(object sender, EventArgs e)
        {
            this.Hide();
            new Form1().Show();
        }

        private void Manager_Form_Load(object sender, EventArgs e)
        {

        }
    }
}
