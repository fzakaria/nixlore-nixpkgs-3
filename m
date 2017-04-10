From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Remove empty longDescription
Date: Mon, 10 Apr 2017 18:10:53 +0000
Message-ID: <24803.patch.1a380c094fbc@nixpkgs.nixlore.dev>
In-Reply-To: <24803@nixpkgs.nixlore.dev>
References: <24803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24803/commits/1a380c094fbc428e152d781b44219662c4c4e36b
X-GitHub-Login: pajowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/browserpass/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
index 6d14abbb34a7..edc46fee5828 100644
--- a/pkgs/tools/security/browserpass/default.nix
+++ b/pkgs/tools/security/browserpass/default.nix
@@ -27,7 +27,6 @@ buildGoPackage rec {
 
   meta = {
     description = "A Chrome & Firefox extension for zx2c4's pass";
-    longDescription = "";
     homepage = "https://github.com/dannyvankooten/browserpass";
     license = stdenv.lib.licenses.mit;
     platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
