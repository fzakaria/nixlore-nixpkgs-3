From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Change homepage URL to RTD page
Date: Thu, 19 Mar 2020 08:12:04 +0000
Message-ID: <82926.patch.7d93e5b24a27@nixpkgs.nixlore.dev>
In-Reply-To: <82926@nixpkgs.nixlore.dev>
References: <82926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82926/commits/7d93e5b24a271fb266cada5a496444bc8a9cb5bd
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdfposter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pdfposter/default.nix b/pkgs/development/python-modules/pdfposter/default.nix
index 47dff673de4a..d7216ad77718 100644
--- a/pkgs/development/python-modules/pdfposter/default.nix
+++ b/pkgs/development/python-modules/pdfposter/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   meta = with stdenv.lib; {
     description = "Split large pages of a PDF into smaller ones for poster printing";
-    homepage = https://gitlab.com/pdftools/pdfposter;
+    homepage = "https://pdfposter.readthedocs.io";
     license = licenses.gpl3;
     maintainers = with maintainers; [ wamserma ];
     platforms = platforms.all;
