let
    // Baca CSV hasil run_sql.py
    Sumber = Csv.Document(
        File.Contents("C:\Users\Arif Raharjo\Documents\olist-business-analysis\data\model\dim_customer.csv"),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    // Baris pertama jadi nama kolom
    DenganHeader = Table.PromoteHeaders(Sumber, [PromoteAllScalars = true]),
    // Ubah tipe data pakai locale en-US supaya titik desimal terbaca benar
    TipeData = Table.TransformColumnTypes(DenganHeader, {{"customer_unique_id", type text}, {"customer_state", type text}, {"first_purchase_date", type date}, {"cohort_month", type date}, {"last_purchase_date", type date}, {"recency_days", Int64.Type}, {"frequency", Int64.Type}, {"monetary", type number}, {"is_repeat_customer", type logical}, {"rfm_segment", type text}}, "en-US")
in
    TipeData
