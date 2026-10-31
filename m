From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] ski: 0.4.1 -> 0.4.4
Date: Sat, 31 Oct 2026 20:46:47 +0000
Message-ID: <581531.patch.4db487e760eb@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/4db487e760ebe4ac2100431d3f34b48c190ac2d4
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204647.-hKLMsroPDZpp5P_VQI6nG-KlX4vn2N1Op-ZRdbINXs@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index b8344639a587..2289f2a181e5 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.4.1";
+  version = "0.4.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NRBmTu64M+1YT0vVVaYgMWO9JVqCRsc7p+Sl1PyaeBQ=";
+    hash = "sha256-nUdvZi8yA9F2KRgoSo0cwvjA0RltqT6ja3C/0+JCII4=";
   };
 
-  cargoHash = "sha256-amz6Yo//v8UUMmZJ6kFsjkk9nliuT3vE6A7p1zKmWJo=";
+  cargoHash = "sha256-nnpE0+0Wld3NzwyXQyFpjlF/IytRx1r3zHyH32VKHFc=";
 
   nativeBuildInputs = [
     pkg-config
