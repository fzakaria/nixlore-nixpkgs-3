From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-filters: 1.25.12 -> 1.26.0
Date: Mon, 23 Dec 2019 06:22:12 +0000
Message-ID: <76222.patch.7014f00710fb@nixpkgs.nixlore.dev>
In-Reply-To: <76222@nixpkgs.nixlore.dev>
References: <76222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76222/commits/7014f00710fb1ef2ec65273a8a9afee33de87adf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/filters.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
index 76f68e507506..7f8c87d4b612 100644
--- a/pkgs/misc/cups/filters.nix
+++ b/pkgs/misc/cups/filters.nix
@@ -9,11 +9,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "cups-filters";
-  version = "1.25.12";
+  version = "1.26.0";
 
   src = fetchurl {
     url = "https://openprinting.org/download/cups-filters/${pname}-${version}.tar.xz";
-    sha256 = "1kv25011iyzvd33n5zmmn1z2p6pzk26hmmw6qvjjnx8p3sp7raqn";
+    sha256 = "01sz2rxkm3p90rcs0a4zzl22psb0ws628gndlhp2sdw8ax2pfc6n";
   };
 
   nativeBuildInputs = [ pkgconfig makeWrapper ];
