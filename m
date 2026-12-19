From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.75.1727 -> 2.76.1736
Date: Sat, 19 Dec 2026 21:23:38 +0000
Message-ID: <604804.patch.4408ffc88079@nixpkgs.nixlore.dev>
In-Reply-To: <604804@nixpkgs.nixlore.dev>
References: <604804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604804/commits/4408ffc8807982bf7f9393391cf70633e5edd3ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roon-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index c1917b69fb24..127ca3f7fa53 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -16,7 +16,7 @@
   stdenv,
 }:
 let
-  version = "2.75.1727";
+  version = "2.76.1736";
   urlVersion = builtins.replaceStrings [ "." ] [ "0" ] version;
 in
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-8ZAKUAkoVPwfErikKJrAcMDvLlsSI/Yse/Ae5WpW3Xo=";
+    hash = "sha256-IxqsAOr6CZle5kqhyTsWxnE4IAQj39YQFxPeQCDo+qY=";
   };
 
   dontConfigure = true;
