From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] wlr-utils: 1.12.1 -> 1.12.2
Date: Sat, 21 Nov 2026 12:31:36 +0000
Message-ID: <591265.patch.bd7a855ed546@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/bd7a855ed54639b46490fda59159c7ce7b46d5ba
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123136.kZjoaDd8kBHbkAa7P5SUKmZvD-6kmhuNaRpv8nuegfs@z>

https://github.com/sjourdois/wlr-utils/blob/v1.12.2/CHANGELOG.md
---
 pkgs/by-name/wl/wlr-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlr-utils/package.nix b/pkgs/by-name/wl/wlr-utils/package.nix
index 39cad28ada6c..419b651b99de 100644
--- a/pkgs/by-name/wl/wlr-utils/package.nix
+++ b/pkgs/by-name/wl/wlr-utils/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wlr-utils";
-  version = "1.12.1";
+  version = "1.12.2";
 
   src = fetchFromGitHub {
     owner = "sjourdois";
     repo = "wlr-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PdHaeG3rTSfWbCIBw13KtQ7xRH2gY23G7UK8xe3oJ3c=";
+    hash = "sha256-TGQldZrbe3BvUqHzqA06TyRLXg+VjTgobPqHnX2pnSw=";
   };
 
-  cargoHash = "sha256-EHVwWusFsNZMShtI9nZIwolUsQjcbFue3lngPWcNr6k=";
+  cargoHash = "sha256-KbEbNFnHadIWlBAVhQHmpaEWzg1xTdZ7H/XQE/Sy0ys=";
 
   nativeBuildInputs = [
     pkg-config
