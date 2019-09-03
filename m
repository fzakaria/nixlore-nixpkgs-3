From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/81] nix-doc-tools: adds xhtml namespace to xsl
Date: Tue, 03 Sep 2019 17:42:56 +0000
Message-ID: <68020.patch.e566c170e7ab@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/e566c170e7ab34bff1af8ff48c5cfdd442b6c55e
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/parameters.xsl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/nix-doc-tools/parameters.xsl b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
index 1401c2c6d56a..6c1bd8cbbb34 100644
--- a/pkgs/tools/misc/nix-doc-tools/parameters.xsl
+++ b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
@@ -2,6 +2,7 @@
 <xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:d="http://docbook.org/ns/docbook"
+ xmlns="http://www.w3.org/1999/xhtml"
  version="1.0">
  <!--
   `ul` option puts the `ul` underneat the parent's `li`, whereas `dd` and `dt` (default)
