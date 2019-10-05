From: =?utf-8?q?Marcial_Gai=C3=9Fert?= <gaisseml@studi.informatik.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-filters: 1.25.0 -> 1.25.6
Date: Sat, 05 Oct 2019 18:02:36 +0000
Message-ID: <70484.patch.43a333a1e41d@nixpkgs.nixlore.dev>
In-Reply-To: <70484@nixpkgs.nixlore.dev>
References: <70484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70484/commits/43a333a1e41d0bb75495a25bbd68d91d38f5dfe7
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/filters.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
index 927755fdb743..05b8c1f7046a 100644
--- a/pkgs/misc/cups/filters.nix
+++ b/pkgs/misc/cups/filters.nix
@@ -9,11 +9,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "cups-filters";
-  version = "1.25.0";
+  version = "1.25.6";
 
   src = fetchurl {
     url = "https://openprinting.org/download/cups-filters/${pname}-${version}.tar.xz";
-    sha256 = "1laiscq8yvynw862calkgbz9irrdkmd5l821q6a6wik1ifd186c1";
+    sha256 = "1pgjk7j2p8m17pwynqd86hxgvz9lyb09ivx18lv6inmygij0pm4j";
   };
 
   nativeBuildInputs = [ pkgconfig makeWrapper ];
