From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Namecoin: update to 0.3.80
Date: Sun, 14 Dec 2014 16:40:31 +0000
Message-ID: <5333.patch.c5a6367baaf0@nixpkgs.nixlore.dev>
In-Reply-To: <5333@nixpkgs.nixlore.dev>
References: <5333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5333/commits/c5a6367baaf006cf12d5c7b98b17a08c4004afa2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/namecoind.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/namecoind.nix b/pkgs/applications/altcoins/namecoind.nix
index 582e5ce960c0..baf6ba0dbc0e 100644
--- a/pkgs/applications/altcoins/namecoind.nix
+++ b/pkgs/applications/altcoins/namecoind.nix
@@ -2,12 +2,12 @@
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
-  version = "0.3.76";
+  version = "0.3.80";
   name = "namecoind-${version}";
 
   src = fetchurl {
     url = "https://github.com/namecoin/namecoin/archive/nc${version}.tar.gz";
-    sha256 = "007372j47hb7p89smh3w0p6z70gii9gd4v6agpycqiv4r3n9sv5v";
+    sha256 = "1755mqxpg91wg9hf0ibpj59sdzfmhh73yrpi7hfi2ipabkwmlpiz";
   };
 
   buildInputs = [ db4 boost openssl unzip miniupnpc ];
