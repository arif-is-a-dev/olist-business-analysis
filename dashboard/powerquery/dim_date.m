let
    // Baca CSV hasil run_sql.py
    Sumber = Csv.Document(
        File.Contents("C:\Users\Arif Raharjo\Documents\olist-business-analysis\data\model\dim_date.csv"),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    // Baris pertama jadi nama kolom
    DenganHeader = Table.PromoteHeaders(Sumber, [PromoteAllScalars = true]),
    // Ubah tipe data pakai locale en-US supaya titik desimal terbaca benar
    TipeData = Table.TransformColumnTypes(DenganHeader, {{"date", type date}, {"year", Int64.Type}, {"quarter", Int64.Type}, {"month_number", Int64.Type}, {"month_name", type text}, {"year_month", type text}, {"month_start", type date}, {"weekday_number", Int64.Type}, {"weekday_name", type text}, {"in_analysis_period", type logical}}, "en-US")
in
    TipeData
