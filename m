From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apktool: 3.0.3 -> 3.1.0
Date: Thu, 31 Dec 2026 20:41:10 +0000
Message-ID: <609946.patch.7033df3d025a@nixpkgs.nixlore.dev>
In-Reply-To: <609946@nixpkgs.nixlore.dev>
References: <609946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609946/commits/7033df3d025a668e079af3d0223230de66d55700
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apktool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apktool/package.nix b/pkgs/by-name/ap/apktool/package.nix
index c801c6e4d82a..ff91210cebfa 100644
--- a/pkgs/by-name/ap/apktool/package.nix
+++ b/pkgs/by-name/ap/apktool/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apktool";
-  version = "3.0.3";
+  version = "3.1.0";
 
   src = fetchurl {
     urls = [
       "https://github.com/iBotPeaches/Apktool/releases/download/v${finalAttrs.version}/apktool_${finalAttrs.version}.jar"
     ];
-    hash = "sha256-2/kwsHbGub4I1XxEnKzvw73Wtx69WbMGb8Dh9bFPlCM=";
+    hash = "sha256-P4QrIEyfSmrOQ79vqmftt9Ky+Ba2LGQkIzLYdVSGRxM=";
   };
 
   dontUnpack = true;
