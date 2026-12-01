import tkinter as tk
from tkinter import messagebox
import mysql.connector

# Окно авторизации
root = tk.Tk()
root.title("Вход - ТехноСфера")
root.geometry("300x200")

tk.Label(root, text="Логин:").pack(pady=5)
entry = tk.Entry(root)
entry.pack()

def check_login():
    login = entry.get()
    # Подключение к БД
    conn = mysql.connector.connect(host="localhost", database="shop_db", user="root", password="")
    cursor = conn.cursor()
    # Берем фамилию и имя из твоей таблицы users
    cursor.execute("SELECT lastname, name FROM users WHERE login = %s", (login,))
    result = cursor.fetchone()
    conn.close()

    if result:
        messagebox.showinfo("ОК", f"Вход выполнен! Привет, {result[0]} {result[1]}")
        show_products()
    else:
        messagebox.showerror("Ошибка", "Неверный логин")

def show_products():
    # Подключаемся к правильной базе shop_db
    conn = mysql.connector.connect(host="localhost", database="shop_db", user="root", password="")
    cursor = conn.cursor()
    # Берем название товара (name_tovat), производителя и цену (price)
    cursor.execute("SELECT name_tovat, proizvoditel, price FROM product_model")
    items = cursor.fetchall()
    conn.close()
    
    # Новое окно с товарами
    win = tk.Toplevel()
    win.title("Каталог товаров")
    win.geometry("400x400")
    
    # Заголовок в окне каталога
    tk.Label(win, text="Список товаров", font=("Arial", 14, "bold")).pack(pady=10)
    
    # Выводим каждый товар на экран
    for item in items:
        # item[0] - название, item[1] - производитель, item[2] - цена
        tk.Label(win, text=f"{item[0]} ({item[1]}) - {item[2]} руб.").pack(pady=2)

# Кнопка входа
tk.Button(root, text="Войти", command=check_login, bg="lightgreen").pack(pady=10)

root.mainloop()
