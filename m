From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] ski: 0.4.4 -> 0.4.5
Date: Sat, 31 Oct 2026 20:46:48 +0000
Message-ID: <581531.patch.91e8775c8e2b@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/91e8775c8e2b7754727580f9363b94752bd53ecf
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204648.1dIOND0KJAe09GVCpFXbrJzqUej2PQ0LYtdfFk7gWu4@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 2289f2a181e5..818f9856efa4 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.4.4";
+  version = "0.4.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nUdvZi8yA9F2KRgoSo0cwvjA0RltqT6ja3C/0+JCII4=";
+    hash = "sha256-5adNUCGvcSNMF4nEHQVP4/at75cED1zv1pbmFIQ0hPU=";
   };
 
-  cargoHash = "sha256-nnpE0+0Wld3NzwyXQyFpjlF/IytRx1r3zHyH32VKHFc=";
+  cargoHash = "sha256-95I3u4pnI7E8XjJffoaKgC/nex+oe8fy0fcYEuiFqgI=";
 
   nativeBuildInputs = [
     pkg-config
