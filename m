From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:20 +0000
Message-ID: <72244.patch.4a07494ff43e@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/4a07494ff43e98f4629bf439e23eab37d25b0197
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.org |  1 +
 doc/doc-support/parameters.xml | 14 --------------
 2 files changed, 1 insertion(+), 14 deletions(-)
 create mode 100644 doc/doc-support/parameters.org
 delete mode 100644 doc/doc-support/parameters.xml

diff --git a/doc/doc-support/parameters.org b/doc/doc-support/parameters.org
new file mode 100644
index 000000000000..8b137891791f
--- /dev/null
+++ b/doc/doc-support/parameters.org
@@ -0,0 +1 @@
+
diff --git a/doc/doc-support/parameters.xml b/doc/doc-support/parameters.xml
deleted file mode 100644
index e4b33e66ee4d..000000000000
--- a/doc/doc-support/parameters.xml
+++ /dev/null
@@ -1,14 +0,0 @@
-<?xml version='1.0'?>
-<xsl:stylesheet
-    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-    version="1.0">
- <xsl:param name="section.autolabel" select="1" />
- <xsl:param name="section.label.includes.component.label" select="1" />
- <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'" />
- <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js'" />
- <xsl:param name="xref.with.number.and.title" select="1" />
- <xsl:param name="use.id.as.filename" select="1" />
- <xsl:param name="toc.section.depth" select="0" />
- <xsl:param name="admon.style" select="''" />
- <xsl:param name="callout.graphics.extension" select="'.svg'" />
-</xsl:stylesheet>
