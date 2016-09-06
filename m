From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gqvieq: md5->sha256
Date: Tue, 06 Sep 2016 00:51:33 +0000
Message-ID: <18347.patch.e7477c64996c@nixpkgs.nixlore.dev>
In-Reply-To: <18347@nixpkgs.nixlore.dev>
References: <18347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18347/commits/e7477c64996cc4105f5c1b2b90e49704bb5486be
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gqview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gqview/default.nix b/pkgs/applications/graphics/gqview/default.nix
index d2a819c1a3c2..80391ae061e6 100644
--- a/pkgs/applications/graphics/gqview/default.nix
+++ b/pkgs/applications/graphics/gqview/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = mirror://sourceforge/gqview/gqview-2.1.5.tar.gz;
-    md5 = "4644187d9b14b1dc11ac3bb146f262ea";
+    sha256 = "0ilm5s7ps9kg4f5hzgjhg0xhn6zg0v9i7jnd67zrx9h7wsaa9zhj";
   };
 
   buildInputs = [pkgconfig gtk libpng];
