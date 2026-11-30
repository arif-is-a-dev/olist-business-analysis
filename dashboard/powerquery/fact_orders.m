let
    // Baca CSV hasil run_sql.py
    Sumber = Csv.Document(
        File.Contents("C:\Users\Arif Raharjo\Documents\olist-business-analysis\data\model\fact_orders.csv"),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    // Baris pertama jadi nama kolom
    DenganHeader = Table.PromoteHeaders(Sumber, [PromoteAllScalars = true]),
    // Ubah tipe data pakai locale en-US supaya titik desimal terbaca benar
    TipeData = Table.TransformColumnTypes(DenganHeader, {{"order_id", type text}, {"customer_unique_id", type text}, {"purchase_date", type date}, {"order_status", type text}, {"is_valid_sale", type logical}, {"in_analysis_period", type logical}, {"customer_state", type text}, {"items_count", Int64.Type}, {"product_value", type number}, {"freight_value", type number}, {"order_value", type number}, {"payment_value", type number}, {"main_payment_type", type text}, {"max_installments", Int64.Type}, {"delivery_days", Int64.Type}, {"days_vs_estimate", Int64.Type}, {"is_late", type logical}, {"review_score", Int64.Type}, {"has_comment", type logical}}, "en-US")
in
    TipeData
