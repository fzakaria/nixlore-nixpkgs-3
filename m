From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.pdlib: 1.1.0 -> 1.3.1
Date: Wed, 30 Dec 2026 21:37:53 +0000
Message-ID: <609583.patch.98c800b61387@nixpkgs.nixlore.dev>
In-Reply-To: <609583@nixpkgs.nixlore.dev>
References: <609583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609583/commits/98c800b6138794634985db2353bb4a8e267ac7ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/pdlib/default.nix b/pkgs/development/php-packages/pdlib/default.nix
index 383441e114d4..56f6810714eb 100644
--- a/pkgs/development/php-packages/pdlib/default.nix
+++ b/pkgs/development/php-packages/pdlib/default.nix
@@ -9,13 +9,13 @@
 
 buildPecl (finalAttrs: {
   pname = "pdlib";
-  version = "1.1.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "goodspb";
     repo = "pdlib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AKZ3F2XzEQCeZkacSXBinxeGQrHBmqjP7mDGQ3RBAiE=";
+    hash = "sha256-E+HIBHomZzIdrm52Qh30pxKws5jLLIFaFRl8oXI/bNw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
