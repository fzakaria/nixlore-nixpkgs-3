From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/57] wpa_supplicant: 2.12 -> 2.12.2
Date: Sat, 26 Dec 2026 21:42:08 +0000
Message-ID: <607782.patch.555a35b6bcd2@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/555a35b6bcd23dbc49755070d303896f40ffa1ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24a7f527182f6c265231923ddb54ec88a342e3ec)
---
 pkgs/by-name/wp/wpa_supplicant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wpa_supplicant/package.nix b/pkgs/by-name/wp/wpa_supplicant/package.nix
index e02b75267c4a..3cb167cbac3d 100644
--- a/pkgs/by-name/wp/wpa_supplicant/package.nix
+++ b/pkgs/by-name/wp/wpa_supplicant/package.nix
@@ -18,13 +18,13 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.12";
+  version = "2.12.2";
 
   pname = "wpa_supplicant";
 
   src = fetchurl {
     url = "https://w1.fi/releases/wpa_supplicant-${finalAttrs.version}.tar.gz";
-    hash = "sha256-COI5N+FtAVXlXKsrUfUfvhDYChqpHE4VRCZFBZtzfvY=";
+    hash = "sha256-aTVculQYsb7vuwqx3uhRathjsZq6uUKyJTW2zREwEsU=";
   };
 
   patches = [
