From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nodejs-6_x: use xz instead of gz
Date: Wed, 18 May 2016 18:04:13 +0000
Message-ID: <15543.patch.1159b1561a75@nixpkgs.nixlore.dev>
In-Reply-To: <15543@nixpkgs.nixlore.dev>
References: <15543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15543/commits/1159b1561a75365f9e081bf1b455bf681bf7604d
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v6.nix b/pkgs/development/web/nodejs/v6.nix
index 7ce41e3fcdfe..9ed1db66dde9 100644
--- a/pkgs/development/web/nodejs/v6.nix
+++ b/pkgs/development/web/nodejs/v6.nix
@@ -6,7 +6,7 @@
 import ./nodejs.nix (args // rec {
   version = "6.2.0";
   src = fetchurl {
-    url = "https://nodejs.org/download/release/v${version}/node-v${version}.tar.gz";
-    sha256 = "1fcldsnkk6px5fms405j9z2yv6mmscin5x7sma8bdavqgn283zgw";
+    url = "https://nodejs.org/download/release/v${version}/node-v${version}.tar.xz";
+    sha256 = "14p4ah9gsgifj25g2akp7kyqhnqvq726n74h4rfj7wnidxhgwcw6";
   };
 })
