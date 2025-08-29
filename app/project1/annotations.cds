using ShopService as service from '../../srv/service';
annotate service.OrderItems with @(
 UI: {
		LineItem: [
			{Value: product_ID, Label:'Product Id'},
			{Value: product.name,Label:'Product'},
			{Value: price, Label:'Price'},
			{Value: quantity, Label:'Quantity'},
		],
		Identification: [ 
			{Value: quantity, Label:'Quantity'},
			{Value:  product.name, Label:'Product'},
			{Value: price, Label:'Price'},
		],
		
	},
);

annotate service.Orders with @(

    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'order Date',
                Value : orderDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'total Amount',
                Value : totalAmount,
            },
             {
                $Type : 'UI.DataField',
                Label : 'customer',
                Value : customer_ID,
            }
            ]
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type: 'UI.ReferenceFacet', 
            Label: 'Order Items',
            Target: 'items/@UI.LineItem'
         },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'orderDate',
            Value : orderDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'totalAmount',
            Value : totalAmount,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Customer',
            Value : customer.name,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Status',
            Value : status,
        },
        { 
            $Type: 'UI.DataFieldForAction', 
            Action: 'service.acceptOrder', 
            Label: 'Accept' 
        },
        {
             $Type: 'UI.DataFieldForAction', 
             Action: 'service.rejectOrder', 
             Label: 'Reject' 
        }
    ],
    
);


annotate service.Orders with {
    customer @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Customers',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : customer_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            }            
        ],
    }
};

annotate service.OrderItems with {
    product @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'dbProducts',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : product_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'price',
            }              
        ],
    }
};

