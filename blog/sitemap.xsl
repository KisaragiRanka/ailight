<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:sm="http://www.sitemaps.org/schemas/sitemap/0.9">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="ja">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title>サイトマップ｜AILightブログ</title>
        <style>
          body{font-family:-apple-system,"Hiragino Kaku Gothic ProN","Noto Sans JP",sans-serif;margin:0;background:#F0E6D2;color:#111827;}
          header{background:#111827;color:#fff;padding:14px 16px;font-weight:700;font-size:18px;}
          main{max-width:860px;margin:0 auto;padding:16px;}
          p.note{color:#6b7280;font-size:13px;line-height:1.7;}
          table{width:100%;border-collapse:collapse;margin-top:12px;}
          th,td{border-bottom:1px solid #e5e7eb;padding:10px 8px;text-align:left;font-size:14px;vertical-align:top;}
          th{background:#f9fafb;color:#374151;}
          a{color:#2563eb;text-decoration:none;word-break:break-all;}
          a:hover{text-decoration:underline;}
          td.date{white-space:nowrap;color:#6b7280;}
        </style>
      </head>
      <body>
        <header>AILightブログ サイトマップ</header>
        <main>
          <p class="note">このページは検索エンジン向けのサイトマップを、ブラウザでも見やすい形で表示したものです。各URLをタップするとページへ移動できます。</p>
          <table>
            <tr><th>URL</th><th>最終更新日</th></tr>
            <xsl:for-each select="sm:urlset/sm:url">
              <tr>
                <td><a href="{sm:loc}"><xsl:value-of select="sm:loc"/></a></td>
                <td class="date"><xsl:value-of select="sm:lastmod"/></td>
              </tr>
            </xsl:for-each>
          </table>
        </main>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
