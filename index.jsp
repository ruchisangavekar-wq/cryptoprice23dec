
<%@ page import="java.net.*" %>
<%@ page import="java.net.http.*" %>
<%@ page import="org.json.*" %>

<html>
<head>
    <title>Crypto Price App</title>

    <style>
        * {
            font-size: 30px;
            text-align: center;
        }

        body {
            background-color: ivory;
        }

        table {
            width: 90%;
            margin: auto;
        }

        img {
            height: 50px;
            width: auto;
        }

        input[type=submit] {
            margin: 20px;
        }
    </style>
</head>

<body>

    <h1>Crypto Price App</h1>

    <form method="POST">

        <input type="submit"
               value="Show Live Rates"
               name="btn" />

    </form>

    <table border="3">

        <thead>
            <tr>
                <th>Name</th>
                <th>Symbol</th>
                <th>Current Price</th>
                <th>Market Rank</th>
            </tr>
        </thead>

        <tbody>

<%
    if (request.getParameter("btn") != null)
    {
        try
        {
            String apiUrl =
                "https://api.coingecko.com/api/v3/coins/markets?vs_currency=INR";

            HttpClient client = HttpClient.newHttpClient();

            HttpRequest req = HttpRequest.newBuilder()
                .uri(URI.create(apiUrl))
                .GET()
                .build();

            HttpResponse<String> res =
                client.send(req,
                    HttpResponse.BodyHandlers.ofString());

            if (res.statusCode() == 200)
            {
                String jsonData = res.body();

                JSONArray ja = new JSONArray(jsonData);

                for(int i = 0; i < ja.length(); i++)
                {
                    JSONObject jo = ja.getJSONObject(i);

                    String name = jo.getString("name");
                    String image = jo.getString("image");
                    String symbol = jo.getString("symbol");
                    double cp = jo.getDouble("current_price");
                    int mcr = jo.optInt("market_cap_rank", 0);
%>

                    <tr>
                        <td><%=name %></td>

                        <td>
                            <img src="<%=image %>" />
                            <br/>
                            <%=symbol.toUpperCase() %>
                        </td>

                        <td>&#8377;<%=cp %></td>

                        <td><%=mcr == 0 ? "N/A" : mcr %></td>
                    </tr>

<%
                }
            }
            else
            {
                out.println("<h2>Unable to fetch data. Try again.</h2>");
            }
        }

        catch (Exception e)
        {
            out.println("<h2>Issue: " + e.getMessage() + "</h2>");
        }
    }
%>

        </tbody>

    </table>

</body>
</html>
