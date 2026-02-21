
SELECT COUNT(*) AS total_registros
FROM dw.Fact_Account;

SELECT 
    SUM(total_investment) AS total_inversion,
    SUM(current_balance) AS balance_total
FROM dw.Fact_Account;


SELECT 
    SUM(due_payment) AS total_cartera_vencida
FROM dw.Fact_Account;

SELECT 
    SUM(due_payment) / SUM(total_investment) AS ratio_morosidad
FROM dw.Fact_Account;



/*Análisis por tipo de cliente*/
SELECT 
    ct.client_type,
    COUNT(*) AS cantidad_clientes,
    SUM(f.total_investment) AS inversion_total,
    SUM(f.due_payment) AS deuda_vencida
FROM dw.Fact_Account f
JOIN dw.Dim_ClientType ct 
    ON f.ClientTypeKey = ct.ClientTypeKey
GROUP BY ct.client_type
ORDER BY inversion_total DESC;

/*Análisis por calidad del préstamo*/
SELECT 
    lq.loan_quality,
    COUNT(*) AS total_cuentas,
    AVG(f.current_balance) AS balance_promedio,
    SUM(f.due_payment) AS cartera_vencida
FROM dw.Fact_Account f
JOIN dw.Dim_LoanQuality lq 
    ON f.LoanQualityKey = lq.LoanQualityKey
GROUP BY lq.loan_quality
ORDER BY cartera_vencida DESC;

/*Análisis por modo de pago*/
SELECT 
    rm.repay_mode,
    COUNT(*) AS total_operaciones,
    SUM(f.total_investment) AS inversion_total
FROM dw.Fact_Account f
JOIN dw.Dim_RepayMode rm 
    ON f.RepayModeKey = rm.RepayModeKey
GROUP BY rm.repay_mode;

/*Top 10 clientes con mayor deuda vencida*/
SELECT TOP 10
    c.account_number,
    f.due_payment,
    f.total_investment
FROM dw.Fact_Account f
JOIN dw.Dim_Client c 
    ON f.ClientKey = c.ClientKey
ORDER BY f.due_payment DESC;


/*🔹 Ratio individual por cliente*/
SELECT 
    c.account_number,
    f.total_investment,
    f.due_payment,
    (f.due_payment / NULLIF(f.total_investment,0)) AS ratio_morosidad_cliente
FROM dw.Fact_Account f
JOIN dw.Dim_Client c 
    ON f.ClientKey = c.ClientKey
ORDER BY ratio_morosidad_cliente DESC;