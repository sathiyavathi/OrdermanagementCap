namespace my.shop;

entity Customers {
  key ID   : UUID;
  name     : String(100);
  email    : String(100)  @assert.unique;
  phone    : String(30); 
}

entity dbProducts {
  key ID     : UUID;
  name       : String(100);
  price      : Decimal(10,2);
  stock      : Integer;
}

entity Orders {
  key ID        : UUID;
  orderDate     : Date;
  totalAmount   : Decimal(10,2);
  customer   : Association to Customers;  
  status:String;
 items : Composition of many OrderItems
    on items.order = $self;
}

entity OrderItems {
  key ID        : UUID;
  quantity      : Integer @assert.range: [6, 11];
  price         : Decimal(10,2);
  order      : Association to Orders;
  product    : Association to dbProducts;
}

annotate Customers with {    
    email     @assert.format: '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';   
}