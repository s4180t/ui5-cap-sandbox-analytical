using {cuid} from '@sap/cds/common';

namespace db;

entity Products : cuid {
    name        : String         @title: 'Name';
    description : String         @title: 'Description';
    price       : Decimal(9, 2)  @title: 'Price'  @Measures.Unit: currency;
    currency    : String(3)      @title: 'Currency' @Common.IsCurrency;
    stock       : Integer        @title: 'Stock';
    category    : Association to one Categories
                      on category_ID = category.ID;
    category_ID : UUID;
}

entity Categories : cuid {
    name        : String @title: 'Category Name';
    description : String @title: 'Description';
    products    : Composition of many Products
                      on products.category = $self;
}
