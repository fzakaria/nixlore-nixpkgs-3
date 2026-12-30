From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 5.0.7 -> 5.0.11
Date: Wed, 30 Dec 2026 22:59:48 +0000
Message-ID: <609600.patch.7905e792a9fb@nixpkgs.nixlore.dev>
In-Reply-To: <609600@nixpkgs.nixlore.dev>
References: <609600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609600/commits/7905e792a9fb7348fddf4141205df94a9075929e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 2b9fd9a6c01c..7e10fd30f0e2 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
 }:
 let
-  version = "5.0.7";
+  version = "5.0.11";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${finalAttrs.version}/Unciv.jar";
-    hash = "sha256-ISfd6AU+EgXwSA/Fc7sCxLUUYVq0XELCAyv0ywUu83o=";
+    hash = "sha256-NILJeuYQV9S1zwXTPHO0A/pUMW4MKjTk5/3WZQt5M7M=";
   };
 
   dontUnpack = true;
