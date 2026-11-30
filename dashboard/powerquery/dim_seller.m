let
    // Baca CSV hasil run_sql.py
    Sumber = Csv.Document(
        File.Contents("C:\Users\Arif Raharjo\Documents\olist-business-analysis\data\model\dim_seller.csv"),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    // Baris pertama jadi nama kolom
    DenganHeader = Table.PromoteHeaders(Sumber, [PromoteAllScalars = true]),
    // Ubah tipe data pakai locale en-US supaya titik desimal terbaca benar
    TipeData = Table.TransformColumnTypes(DenganHeader, {{"seller_id", type text}, {"seller_city", type text}, {"seller_state", type text}}, "en-US")
in
    TipeData
