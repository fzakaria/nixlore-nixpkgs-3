From: "Maxine E. Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pico-8: 0.1.12c -> 0.2.0i
Date: Sat, 11 Apr 2020 14:36:25 +0000
Message-ID: <84999.patch.fc76186b6e17@nixpkgs.nixlore.dev>
In-Reply-To: <84999@nixpkgs.nixlore.dev>
References: <84999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84999/commits/fc76186b6e17f5e1ab9850985f24369ff94b08ff
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pico-8/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/pico-8/default.nix b/pkgs/games/pico-8/default.nix
index f4615e406068..e317d4248772 100644
--- a/pkgs/games/pico-8/default.nix
+++ b/pkgs/games/pico-8/default.nix
@@ -6,8 +6,8 @@ let
     else "i386";
 
   sha = if stdenv.system == "x86_64-linux"
-    then "b9d2e793dc6fee94ba4e5e202129dac40491df15dfd19dfe3d9e8884d624d384"
-    else "1cd578f6c50acb7ea95dcedc87c37f088aad8a5e5212e3a78c3d0d37cc70a780";
+    then "9925ad06770a71854b1fee7dc6c69ca0760565ad5f3c0c8d11500f7ad39a445d"
+    else "d83062db0a2df78799ebe590593a215b470a27b834fb71a54052b65217add7af";
 
   desktopItem = makeDesktopItem {
     desktopName = "pico-8";
@@ -23,7 +23,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "pico-8";
-  version = "0.1.12c";
+  version = "0.2.0i";
 
   helpMsg = ''
     We cannot download the full version automatically, as you require a license.
