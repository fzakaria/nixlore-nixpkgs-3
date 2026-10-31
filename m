From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] ski: 0.6.2 -> 0.6.3
Date: Sat, 31 Oct 2026 20:46:58 +0000
Message-ID: <581531.patch.4b3d0d7686a8@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/4b3d0d7686a89121304b197d40bb5284b5cb557c
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204658.MHDYFJM6wy9Rc4JkyBS0zs9Mq6J-Tr8n9cSfuku7sAM@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 0405b6dfaccc..977778f5fbc4 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.6.2";
+  version = "0.6.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/qH7Lk4+crzUW7UrspIao6vCU69ecFOPW2lPJWvdJuI=";
+    hash = "sha256-7nAykhGR3SjGGIGRyC8oYH4vCv3EE+9eX8EY5h4Zpho=";
   };
 
-  cargoHash = "sha256-r9JYMW1cW2sbsXK4Q5G6xb+hozf/s90pB8tuWZ00Q0w=";
+  cargoHash = "sha256-c4c7bxNz8i4msQ/eWQGKstOk8l6xPpqC/v6N+IpJM4Q=";
 
   nativeBuildInputs = [
     pkg-config
