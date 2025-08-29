using {my.shop as my} from '../db/schema';
using { northwind as external } from './external/northwind';

service ShopService {
  entity Customers  as projection on my.Customers;
  entity dbProducts   as projection on my.dbProducts;
  entity Orders     as projection on my.Orders actions{
    action acceptOrder();
    action rejectOrder();
  };
  event OrderAccepted {
  order_ID : UUID;
  status   : String;
  acceptedBy : String;
}
  entity OrderItems as projection on my.OrderItems;

  annotate  Customers with @odata.draft.enabled ;
  annotate Orders with @odata.draft.enabled;

  entity products as projection on external.Products;

}

annotate ShopService.Orders with @UI: {
   LineItem  : [
    { Value: ID },
    { Value: orderDate, Label: 'Order Date' },
    { Value: totalAmount, Label: 'Total Amount' },
    { Value: customer.name, Label: 'Customer' }
   ],
}