From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatou: 0.28.0 -> 1.0.1
Date: Sat, 19 Dec 2026 19:30:20 +0000
Message-ID: <604766.patch.6cf66d193a38@nixpkgs.nixlore.dev>
In-Reply-To: <604766@nixpkgs.nixlore.dev>
References: <604766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604766/commits/6cf66d193a38ac700ac301d25098018229e869a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index 705414393d59..ad1a511fcaca 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "0.28.0";
+  version = "1.0.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+xJ4adebahJvsXspIg4DLWmjlA3ZDIGKKNzq5QRSlok=";
+    hash = "sha256-LmaeWl0x4gTgHYh9R8CwvSsvXdaBcuaPWJUFd6FrmVE=";
   };
 
-  cargoHash = "sha256-RjpKbUR79DwqiVq5Zp9n4xS07DGFYsFRro9Lzxz2Jco=";
+  cargoHash = "sha256-GqquKfEN29M9HctQotIHGcMKjb997lcIHohg9X7FAUs=";
 
   nativeBuildInputs = [
     installShellFiles
