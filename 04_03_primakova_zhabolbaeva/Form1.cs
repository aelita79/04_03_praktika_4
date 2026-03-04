using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.Drawing;
using System.Windows.Forms;

namespace _04._03Praktika
{
    public partial class Form1 : Form
    {
        int fails = 0;
        bool captchaMode = false;
        string captcha = "";
        DateTime blockTime;

        public Form1()
        {
            InitializeComponent();
           
        }

        private void button1_Click(object sender, EventArgs e)
        {
            if (DateTime.Now < blockTime)
            {
                MessageBox.Show($"Подождите {(blockTime - DateTime.Now).Seconds} сек.", "Блокировка");
                return;
            }

            if (captchaMode && captchaTextBox.Text != captcha)
            {
                fails++;
                if (fails >= 2) { blockTime = DateTime.Now.AddSeconds(10); captchaMode = false; }
                MessageBox.Show("Неверная капча!");
                GenerateCaptcha();
                return;
            }

            DB db = DB.getInstance();
            DataTable table = new DataTable();
            MySqlDataAdapter adapter = new MySqlDataAdapter();

            int[] roles = { 2, 1, 3 };
            Form[] forms = { new Manager_Form(), new Admin_Form(), new Form4() };

            for (int i = 0; i < roles.Length; i++)
            {
                table.Clear();
                MySqlCommand cmd = new MySqlCommand("SELECT * FROM User WHERE Login=@l AND Password=@p AND RoleID=@r", db.getConnection());
                cmd.Parameters.AddWithValue("@l", textBox1.Text);
                cmd.Parameters.AddWithValue("@p", textBox2.Text);
                cmd.Parameters.AddWithValue("@r", roles[i]);
                adapter.SelectCommand = cmd;
                adapter.Fill(table);

                if (table.Rows.Count == 1)
                {
                    forms[i].Show();
                    this.Hide();
                    return;
                }
            }

            fails++;
            MessageBox.Show("Неверный логин или пароль!");

            if (fails >= 1 && !captchaMode)
            {
                captchaMode = true;
              
                captchaLabel.Visible = true;
                captchaTextBox.Visible = true;
                GenerateCaptcha();
            }
            else if (fails >= 2)
            {
                blockTime = DateTime.Now.AddSeconds(10);
                captchaMode = false;
                captchaLabel.Visible = captchaTextBox.Visible = false;
            }
        }

        void GenerateCaptcha()
        {
            string chars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
            Random r = new Random();
            captcha = "";
            for (int i = 0; i < 4; i++) captcha += chars[r.Next(chars.Length)];

            Bitmap bmp = new Bitmap(200, 60);
            Graphics g = Graphics.FromImage(bmp);
            g.Clear(Color.White);

            for (int i = 0; i < 4; i++)
            {
                int x = 20 + i * 40 + r.Next(-10, 10);
                int y = 20 + r.Next(-10, 10);
                float angle = r.Next(-30, 30);
                g.TranslateTransform(x, y);
                g.RotateTransform(angle);
                g.DrawString(captcha[i].ToString(), new Font("Arial", 24, FontStyle.Bold), Brushes.Black, 0, 0);
                g.ResetTransform();
            }

            for (int i = 0; i < 3; i++)
                g.DrawLine(Pens.Gray, r.Next(200), r.Next(60), r.Next(200), r.Next(60));

            for (int i = 0; i < 20; i++)
                bmp.SetPixel(r.Next(200), r.Next(60), Color.FromArgb(r.Next(256), r.Next(256), r.Next(256)));

            captchaLabel.Image = bmp;
            captchaTextBox.Text = "";
        }

        private void button2_Click(object sender, EventArgs e)
        {
            new Product().Show();
            this.Hide();
        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }
    }
}