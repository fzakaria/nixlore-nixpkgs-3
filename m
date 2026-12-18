From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 5.0.6 -> 5.0.7
Date: Fri, 18 Dec 2026 13:48:57 +0000
Message-ID: <604218.patch.8968b97faf83@nixpkgs.nixlore.dev>
In-Reply-To: <604218@nixpkgs.nixlore.dev>
References: <604218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604218/commits/8968b97faf8303b04111d81517e458bab1d9d245
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index da2183d75cc4..75eed6ee5670 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
 }:
 let
-  version = "5.0.6";
+  version = "5.0.7";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-5HouUaN3zCzGXKS8NNzx1RRdfIsJbsiAHok2RkuGpm0=";
+    hash = "sha256-ISfd6AU+EgXwSA/Fc7sCxLUUYVq0XELCAyv0ywUu83o=";
   };
 
   dontUnpack = true;
