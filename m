From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffin: 6.8.8 -> 6.8.9
Date: Thu, 17 Dec 2026 02:21:47 +0000
Message-ID: <603486.patch.7d9d2b94c328@nixpkgs.nixlore.dev>
In-Reply-To: <603486@nixpkgs.nixlore.dev>
References: <603486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603486/commits/7d9d2b94c3286140aca8c1d0ed3f14a25fe31f3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index 516a3dd77367..01ef9689c6fc 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -46,7 +46,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "muffin";
-  version = "6.8.8";
+  version = "6.8.9";
 
   outputs = [
     "out"
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "muffin";
     rev = finalAttrs.version;
-    hash = "sha256-opQ445w/er8ifWkboXIEbNlPhKNJItkWy8CkjZZp9qo=";
+    hash = "sha256-NHzuIQZSWyHSdhxr+8XcHdBfasyof6wF7s6WDpHxeKc=";
   };
 
   patches = [
