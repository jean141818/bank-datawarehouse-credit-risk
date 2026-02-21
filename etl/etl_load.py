import pandas as pd
import pyodbc
import numpy as np

# 1. Leer el archivo
df = pd.read_csv("credit_risk_dataset (1).csv")

# 2. Transformar Yes/No a números (1.0 / 0.0) para que encaje en el FLOAT de tu BD
mapeo_booleanos = {'Yes': 1.0, 'No': 0.0, 'yes': 1.0, 'no': 0.0}
df['compensation_charged'] = df['compensation_charged'].map(mapeo_booleanos)

# 3. Limpiar las demás columnas numéricas que esperan FLOAT
numeric_cols = [
    "total_investment",
    "current_balance",
    "due_payment"
]

for col in numeric_cols:
    df[col] = (
        df[col]
        .astype(str)
        .str.replace(",", "", regex=False)
        .str.replace("$", "", regex=False)
        .str.strip()
    )
    df[col] = pd.to_numeric(df[col], errors="coerce")

# 4. Asegurar que account_number sea texto para encajar en tu VARCHAR(50)
df['account_number'] = df['account_number'].astype(str)

# 5. Castear todo a object y reemplazar NaNs por None (para los NULLs de SQL)
df = df.astype(object)
df = df.where(pd.notnull(df), None)

# 6. Inserción a la base de datos
try:
    conn = pyodbc.connect(
        "DRIVER={ODBC Driver 17 for SQL Server};"
        "SERVER=HPJEAN1814\\SQLEXPRESS;"
        "DATABASE=BankDW;"
        "Trusted_Connection=yes;"
    )

    cursor = conn.cursor()
    
    # Ahora que los tipos coinciden perfectamente con tu tabla, 
    # fast_executemany debería funcionar sin problema.
    cursor.fast_executemany = True

    insert_query = """
    INSERT INTO staging.credit_risk_raw
    (account_number,total_investment,current_balance,
    marital_status,gender,due_payment,
    compensation_charged,client_type,
    loan_quality,repay_mode)
    VALUES (?,?,?,?,?,?,?,?,?,?)
    """

    data = df.values.tolist()

    cursor.executemany(insert_query, data)
    conn.commit()

    print("Datos cargados correctamente 🚀")

except pyodbc.Error as e:
    print(f"Error de base de datos: {e}")
except Exception as e:
    print(f"Ocurrió un error general: {e}")

finally:
    if 'cursor' in locals():
        cursor.close()
    if 'conn' in locals():
        conn.close()

