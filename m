From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] broot: 1.63.0 -> 1.64.0
Date: Fri, 28 Aug 2026 20:55:23 +0000
Message-ID: <557507.patch.cf47f778ea8a@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/cf47f778ea8a09020bea908c7ff16393f0dbe06f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205523.AqDmg7O8w9wBWXPuh2JAX_SGYhsge8fEnxk36BsmU2A@z>

---
 pkgs/by-name/br/broot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index 6ec6a212f203..b7db82353ffe 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "broot";
-  version = "1.63.0";
+  version = "1.64.0";
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = "broot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2fwZV2dxcsSon8jBEKSTXbYlsio4Zz1/JahfYwK2CDE=";
+    hash = "sha256-sFSI9WfLUDIBQoqif68sGWZocpBiOnZy4D8qNmtkWGg=";
   };
 
-  cargoHash = "sha256-s9RsLVDBgnzlkUSKhCjXoqWBNuwzunh/hpHVtE1koG0=";
+  cargoHash = "sha256-Xfp70dxLtj+5d2pUh2UE6648Pqp3KxToZyVGwYXn3ms=";
 
   nativeBuildInputs = [
     installShellFiles
