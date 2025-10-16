using {db} from '../db/schema.cds';

service Service {
    entity Categories        as projection on db.Categories;

    @readonly
    entity ProductsAnalytics as
        projection on db.Products {
            @Analytics.Dimension
            @title: 'Name'
            ID,
            @Analytics.Measure
            price,
            @Analytics.Dimension
            @title: 'Category'
            category_ID,
            @Analytics.Dimension
            currency,
            category.name as category_Name,
            @Analytics.Measure
            stock,
            *
        };
}

annotate Service.ProductsAnalytics with @(
    Aggregation.ApplySupported: {
        $Type                 : 'Aggregation.ApplySupportedType',
        PropertyRestrictions  : true,
        AggregatableProperties: [{
            $Type   : 'Aggregation.AggregatablePropertyType',
            Property: price,
        }, ],
        GroupableProperties   : [
            category_ID,
            currency,
            name
        ],
        Transformations       : ['aggregate'],
    },
    UI.LineItem               : [
        {
            $Type: 'UI.DataField',
            Value: ID,
        },
        {
            $Type: 'UI.DataField',
            Value: category_Name,
        },
        {
            $Type: 'UI.DataField',
            Value: price,
        },
        {
            $Type: 'UI.DataField',
            Value: stock,
        },
    ],
    UI.PresentationVariant    : {
        $Type         : 'UI.PresentationVariantType',
        GroupBy       : [category_Name],
        Visualizations: ['@UI.LineItem'],
    },
) {
    @Common.Text                    : name
    @Common.Text.@UI.TextArrangement: #TextOnly
    ID;

    @Common.Text                    : category_Name
    @Common.Text.@UI.TextArrangement: #TextOnly
    category_ID;
};
