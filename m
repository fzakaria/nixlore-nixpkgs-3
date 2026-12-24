From: "marcodm" <marcodemayda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] better match meta.description guidelines
Date: Thu, 24 Dec 2026 23:51:50 +0000
Message-ID: <607086.patch.62d8e65e1cf4@nixpkgs.nixlore.dev>
In-Reply-To: <607086@nixpkgs.nixlore.dev>
References: <607086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607086/commits/62d8e65e1cf47a8f86d7a723c29ec4efd2ccdb23
X-GitHub-Login: marcodemayda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sumatrapdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sumatrapdf/package.nix b/pkgs/by-name/su/sumatrapdf/package.nix
index 0c30a7ce5980..41be423c1eee 100644
--- a/pkgs/by-name/su/sumatrapdf/package.nix
+++ b/pkgs/by-name/su/sumatrapdf/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "SumatraPDF is a multi-format (PDF, EPUB, MOBI, CBZ, CBR, FB2, CHM, XPS, DjVu) reader";
+    description = "Fast, small and customizable multi-format (PDF, EPUB, DjVu, etc...) reader";
     homepage = "https://www.sumatrapdfreader.org/";
     license = with lib.licenses; [
       gpl3Only
