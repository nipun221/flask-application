import os
import psycopg2
from flask import Flask, render_template_string

app = Flask(__name__)

# Database connection settings from environment variables
DB_HOST = os.environ.get("DB_HOST", "localhost")
DB_NAME = os.environ.get("DB_NAME", "postgres")
DB_USER = os.environ.get("DB_USER", "postgres")
DB_PASS = os.environ.get("DB_PASS", "password")

def get_db_connection():
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASS
        )
        return conn
    except Exception as e:
        print(f"Database connection failed: {e}")
        return None

@app.route('/')
def home():
    conn = get_db_connection()
    if conn:
        db_status = "Successfully connected to the Database! 🚀"
        conn.close()
    else:
        db_status = "Waiting for Database connection... ⏳"

    html = """
    <html>
        <head><title>DevOps 3-Tier App</title></head>
        <body style="font-family: Arial, sans-serif; text-align: center; margin-top: 50px;">
            <h1>Welcome to the DevOps 3-Tier Web App</h1>
            <p><strong>Database Status:</strong> {{ status }}</p>
        </body>
    </html>
    """
    return render_template_string(html, status=db_status)

@app.route('/health')
def health_check():
    return "OK", 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)