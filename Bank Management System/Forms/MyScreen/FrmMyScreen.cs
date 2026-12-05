using System;
using System.Drawing;
using System.Windows.Forms;

namespace Bank_Management_System.Forms.MyScreen
{
    public partial class FrmMyScreen : Form
    {
        public FrmMyScreen()
        {
            InitializeComponent();
        }

        private void btnClose_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}