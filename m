From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix meta.description
Date: Thu, 19 Mar 2020 08:12:02 +0000
Message-ID: <82926.patch.1da9a35a5355@nixpkgs.nixlore.dev>
In-Reply-To: <82926@nixpkgs.nixlore.dev>
References: <82926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82926/commits/1da9a35a53555c679d9a58fcd0428d57a89a7794
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdfposter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pdfposter/default.nix b/pkgs/development/python-modules/pdfposter/default.nix
index d0621a400f3f..47dff673de4a 100644
--- a/pkgs/development/python-modules/pdfposter/default.nix
+++ b/pkgs/development/python-modules/pdfposter/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   };
 
   meta = with stdenv.lib; {
-    description = "pdfposter is much like poster does for Postscript files, but working with PDF.";
+    description = "Split large pages of a PDF into smaller ones for poster printing";
     homepage = https://gitlab.com/pdftools/pdfposter;
     license = licenses.gpl3;
     maintainers = with maintainers; [ wamserma ];
