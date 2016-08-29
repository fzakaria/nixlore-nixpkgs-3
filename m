From: "Balletie" <skip_meesie@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-fonts: Fix output hash
Date: Mon, 29 Aug 2016 18:42:11 +0000
Message-ID: <18092.patch.a75793fa78c9@nixpkgs.nixlore.dev>
In-Reply-To: <18092@nixpkgs.nixlore.dev>
References: <18092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18092/commits/a75793fa78c94547f48272a939b6fb9d16387536
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/google-fonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
index 0e41cd4e6b71..e308da4d02d2 100644
--- a/pkgs/data/fonts/google-fonts/default.nix
+++ b/pkgs/data/fonts/google-fonts/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = "0q03gg0sh2mljlbmhamnxz28d13znh9dzca84p554s7pwg6z4wca";
+  outputHash = "13l78kdn5px2n5jkbdmligmmgij7dlfkvahgy6wmg3515496cj7k";
 
   meta = with stdenv.lib; {
     homepage = https://www.google.com/fontsl;
