From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-brush: 2.34.0 -> 2.35.0
Date: Thu, 31 Dec 2026 03:39:19 +0000
Message-ID: <609698.patch.723811cc7bb7@nixpkgs.nixlore.dev>
In-Reply-To: <609698@nixpkgs.nixlore.dev>
References: <609698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609698/commits/723811cc7bb71cba236d112b48c843419795978a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/op/open-brush/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-brush/package.nix b/pkgs/by-name/op/open-brush/package.nix
index 9951083bc31f..0a656de2eb71 100644
--- a/pkgs/by-name/op/open-brush/package.nix
+++ b/pkgs/by-name/op/open-brush/package.nix
@@ -32,12 +32,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-brush";
-  version = "2.34.0";
+  version = "2.35.0";
 
   # source build is not worth it for unity based projects
   src = fetchzip {
     url = "https://github.com/icosa-foundation/open-brush/releases/download/${finalAttrs.version}/OpenBrush_Linux_${finalAttrs.version}.zip";
-    hash = "sha256-CXKsOOaCZItDn1Q3TGTyvZZuFTCFXN0Bqpci1nN9JnY=";
+    hash = "sha256-kNLEVfhwadnAECZg1DMJJc+IPtCm2yiDJfMJ5mZntzw=";
   };
 
   strictDeps = true;
