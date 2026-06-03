import tkinter as tk
from tkinter import ttk
from run_clips import ClipsInferenceEngine

class RestaurantApp:
    def __init__(self, root):
        self.root = root
        self.engine = ClipsInferenceEngine()
        
        self.root.title("نظام اقتراح الأطباق")
        self.root.geometry("400x400")
        
        tk.Label(root, text="الفصل:").pack()
        self.season = ttk.Combobox(root, values=["صيف", "شتاء", "ربيع", "خريف"])
        self.season.set("صيف")
        self.season.pack()
        
        tk.Label(root, text="التفضيل:").pack()
        self.pref = ttk.Combobox(root, values=["رئيسية", "مقبلات"])
        self.pref.set("خفيف")
        self.pref.pack()
        
        tk.Button(root, text="اقترح", command=self.suggest).pack(pady=10)
        
        self.result = tk.Listbox(root, width=40, height=10)
        self.result.pack(pady=5)
    
    def suggest(self):
        self.result.delete(0, tk.END)
        dishes = self.engine.suggest(self.season.get(), self.pref.get())
        for dish in dishes:
            self.result.insert(tk.END, dish["name"])

if __name__ == "__main__":
    root = tk.Tk()
    app = RestaurantApp(root)
    root.mainloop()