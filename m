From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] teeworlds: 0.6.3 -> 0.6.4 for CVE-2016-9400
Date: Wed, 07 Dec 2016 12:26:13 +0000
Message-ID: <20973.patch.4c5a1980198e@nixpkgs.nixlore.dev>
In-Reply-To: <20973@nixpkgs.nixlore.dev>
References: <20973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20973/commits/4c5a1980198eb482e2e73c30beb8c0d13e07d246
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/teeworlds/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
index ea337c208dff..504353afebef 100644
--- a/pkgs/games/teeworlds/default.nix
+++ b/pkgs/games/teeworlds/default.nix
@@ -3,11 +3,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "teeworlds-0.6.3";
+  name = "teeworlds-0.6.4";
 
   src = fetchurl {
-    url = "https://downloads.teeworlds.com/teeworlds-0.6.3-src.tar.gz";
-    sha256 = "0yq7f3yan07sxrhz7mzwqv344nfmdc67p3dg173631w9fb1yf3j9";
+    url = "https://downloads.teeworlds.com/teeworlds-0.6.4-src.tar.gz";
+    sha256 = "1qlqzp4wqh1vnip081lbsjnx5jj5m5y4msrcm8glbd80pfgd2qf2";
   };
 
   # we always want to use system libs instead of these
