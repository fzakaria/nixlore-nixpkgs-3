From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/81] params: use UTF-8 content type
Date: Tue, 03 Sep 2019 17:41:50 +0000
Message-ID: <68020.patch.dad366a56392@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/dad366a563927fc14f9d391460a4312552717a79
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.xsl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index 9834e58fa2d5..9128ea0a4aee 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -9,6 +9,7 @@
  <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js ./search.js ./elasticlunr.min.js'" />
  <xsl:param name="xref.with.number.and.title" select="1" />
  <xsl:param name="use.id.as.filename" select="1" />
+ <xsl:param name="chunker.output.encoding" select="'UTF-8'" />
  <xsl:param name="toc.section.depth" select="99" />
  <xsl:param name="admon.style" select="''" />
  <xsl:param name="callout.graphics.extension" select="'.svg'" />
