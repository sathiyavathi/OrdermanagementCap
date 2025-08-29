const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
    /* connect to northwind service */
  const external = await cds.connect.to('northwind');
  const db = await cds.connect.to('db');

  /* get entities declared in local  */
  const { products,dbProducts,Orders,OrderItems } = this.entities;

  this.on('READ', products, req => {

    return external.tx(req).run(req.query);
  });

  this.after('CREATE', Orders, async (req, data) => {
    db.run(
      UPDATE('Orders').set({ status: 'OPEN' }).where({ ID: data.ID })
    );
  });

  
  this.on('acceptOrder', async (req) => {
    debugger;
    console.log(req.params);
    const ID = req.params[0].ID;
     db.run(
      UPDATE('Orders').set({ status: 'ACCEPTED' }).where({ ID })
    );
    console.log("order")
    await this.emit('OrderAccepted', {
        order_ID: ID,
        status: 'Accepted',
        acceptedBy: req.user.id
      });
    return { message: `Order ${ID} accepted.` };
  });

  
  this.on('rejectOrder', async (req) => {
    const ID = req.params[0].ID;
    await db.run(
      UPDATE('Orders').set({ status: 'REJECTED' }).where({ ID })
    );
    return { message: `Order ${ID} rejected.` };
  });

  this.on('orderAccepted', async (msg) => {
  const { ID, user } = msg.data;
  console.log( ID)
  });

  this.after(['CREATE,UPDATE'],Orders, async (req) => {
    const { orderID } = req.data;
    const items = await db.run(SELECT.from('OrderItems').where({ order_ID: orderID }));
    const total = items.reduce((sum, i) => sum + i.quantity * i.price, 0);
    await db.run(UPDATE('Orders').set({ totalAmount: total }).where({ ID: orderID }));
    return total;
});

  this.before(['CREATE', 'UPDATE'], dbProducts, (req) => { 
   console.log(req);
  if (req.data.price && req.data.price < 1) {
    req.error(400, 'Price cannot be less than 1');
  }
});
});