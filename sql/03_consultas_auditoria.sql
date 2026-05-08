
SELECT 
    (SELECT COUNT(*) FROM customers) AS total_clientes,
    (SELECT COUNT(*) FROM orders) AS total_pedidos,
    (SELECT COUNT(*) FROM order_items) AS total_itens_vendidos;
	