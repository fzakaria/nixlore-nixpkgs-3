From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Darkcoin: update to 0.10.99.99
Date: Sun, 14 Dec 2014 16:40:29 +0000
Message-ID: <5333.patch.df8d1d0ccbce@nixpkgs.nixlore.dev>
In-Reply-To: <5333@nixpkgs.nixlore.dev>
References: <5333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5333/commits/df8d1d0ccbce45e68b5b86ac65f4ed8eeee243eb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/darkcoin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/darkcoin.nix b/pkgs/applications/altcoins/darkcoin.nix
index fb8c863de250..56d22d0b53b2 100644
--- a/pkgs/applications/altcoins/darkcoin.nix
+++ b/pkgs/applications/altcoins/darkcoin.nix
@@ -7,11 +7,11 @@ with stdenv.lib;
 stdenv.mkDerivation rec {
 
   name = "darkcoin" + (toString (optional (!withGui) "d")) + "-" + version;
-  version = "0.9.13.15";
+  version = "0.10.99.99";
 
   src = fetchurl {
     url = "https://github.com/darkcoin/darkcoin/archive/v${version}.tar.gz";
-    sha256 = "1kly2y3g4dr1jwwf81smqvc7k662x6rvg4ggmxva1yaifb67bgjb";
+    sha256 = "1a05a7l878klg4wqk9ykndkhyknrd7jp75v38k99qgk5fi8wa752";
   };
 
   buildInputs = [ pkgconfig glib openssl db48 boost zlib miniupnpc ]
