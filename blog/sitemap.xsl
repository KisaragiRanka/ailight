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
          header{background:rgba(17,24,39,.92);color:#fff;padding:12px 16px;font-weight:700;font-size:18px;box-shadow:0 4px 24px rgba(17,24,39,.18);position:relative;overflow:hidden;}
          header::after{content:"";position:absolute;inset:0;background:linear-gradient(115deg,transparent 32%,rgba(255,255,255,.13) 50%,transparent 68%);transform:translateX(-130%);animation:lg-sheen 10s ease-in-out infinite;pointer-events:none;}
          @keyframes lg-sheen{0%,55%{transform:translateX(-130%)}90%,100%{transform:translateX(130%)}}
          @media (prefers-reduced-motion:reduce){header::after{animation:none}}
          main{max-width:860px;margin:0 auto;padding:16px;}
          p.note{color:#5b6472;font-size:13px;line-height:1.7;}
          table{width:100%;border-collapse:separate;border-spacing:0;margin-top:12px;background:rgba(248,250,252,.58);border:1px solid rgba(255,255,255,.7);border-radius:8px;overflow:hidden;box-shadow:0 8px 32px rgba(17,24,39,.12);}
          th,td{border-bottom:1px solid #e5e7eb;padding:8px;text-align:left;font-size:14px;vertical-align:top;}
          tr:last-child td{border-bottom:none;}
          tbody tr,table tr{transition:background .25s ease;}
          table tr:hover{background:rgba(255,255,255,.55);}
          th{background:rgba(249,250,251,.85);color:#374151;}
          a{color:#2563eb;text-decoration:none;word-break:break-all;}
          a:hover{text-decoration:underline;}
          td.date{white-space:nowrap;color:#6b7280;}

          .tide{height:28px;background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='120' height='28' viewBox='0 0 120 28'%3E%3Cpath d='M0 15 Q15 7 30 15 T60 15 T90 15 T120 15 V28 H0 Z' fill='%23111827' fill-opacity='0.10'/%3E%3C/svg%3E"),url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='180' height='28' viewBox='0 0 180 28'%3E%3Cpath d='M0 18 Q22 10 45 18 T90 18 T135 18 T180 18 V28 H0 Z' fill='%23C6713F' fill-opacity='0.14'/%3E%3C/svg%3E");background-repeat:repeat-x;animation:tide-drift 14s linear infinite;}
          @keyframes tide-drift{from{background-position:0 0,0 0}to{background-position:120px 0,-180px 0}}
          @media (prefers-reduced-motion:reduce){.tide{animation:none}}
        </style>
      </head>
      <body>
        <header>AILightブログ サイトマップ</header>
        <div class="tide" aria-hidden="true"></div>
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
