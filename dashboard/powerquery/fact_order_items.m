let
    // Baca CSV hasil run_sql.py
    Sumber = Csv.Document(
        File.Contents("C:\Users\Arif Raharjo\Documents\olist-business-analysis\data\model\fact_order_items.csv"),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    // Baris pertama jadi nama kolom
    DenganHeader = Table.PromoteHeaders(Sumber, [PromoteAllScalars = true]),
    // Ubah tipe data pakai locale en-US supaya titik desimal terbaca benar
    TipeData = Table.TransformColumnTypes(DenganHeader, {{"order_id", type text}, {"order_item_id", Int64.Type}, {"customer_unique_id", type text}, {"purchase_date", type date}, {"is_valid_sale", type logical}, {"in_analysis_period", type logical}, {"product_id", type text}, {"seller_id", type text}, {"price", type number}, {"freight_value", type number}, {"item_value", type number}, {"is_late", type logical}, {"review_score", Int64.Type}}, "en-US")
in
    TipeData
