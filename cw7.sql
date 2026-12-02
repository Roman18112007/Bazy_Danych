Select * From Klient
where Client_id not in (
 select distinct CLIENT_ID
 from Order1
 where client_id is not null)
 
Select u.UNIT_NAME
 FROM INVENTORY1 i
 Right join UNIT u
	on i.UNIT_ID = u.UNIT_ID
where i.UNIT_ID is null;

Select p.product_name,
avg(pos.sell_price - p.purchase_price) as srednia_roznica
from ORDER_POSITION1 pos
join PRODUCT1 p
ON pos.POSITION_ID = p.PRODUCT_ID
group by p.PRODUCT_ID, p.PRODUCT_NAME
order by srednia_roznica desc;


