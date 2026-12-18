From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drumkv1: 1.5.2 -> 1.5.3
Date: Fri, 18 Dec 2026 01:06:02 +0000
Message-ID: <604018.patch.362ca8ca9520@nixpkgs.nixlore.dev>
In-Reply-To: <604018@nixpkgs.nixlore.dev>
References: <604018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604018/commits/362ca8ca95207a8a3a7d65d3011f3b846e41ce43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drumkv1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drumkv1/package.nix b/pkgs/by-name/dr/drumkv1/package.nix
index a74f97c9733c..360d0095ff83 100644
--- a/pkgs/by-name/dr/drumkv1/package.nix
+++ b/pkgs/by-name/dr/drumkv1/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drumkv1";
-  version = "1.5.2";
+  version = "1.5.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/drumkv1/drumkv1-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4rR0JNtQOC5a2ihc/Z0F4+rSEy5aSLNyFu5YzYhF6Og=";
+    hash = "sha256-XXBpyS/2s+ktq0fQ4lH9hNwGtfxdPR2sKK+mXYVKROU=";
   };
 
   buildInputs = [
