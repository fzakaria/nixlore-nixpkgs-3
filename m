From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgdog: 0.1.68 -> 0.1.69
Date: Sat, 26 Dec 2026 06:49:36 +0000
Message-ID: <607540.patch.84d8131187b2@nixpkgs.nixlore.dev>
In-Reply-To: <607540@nixpkgs.nixlore.dev>
References: <607540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607540/commits/84d8131187b2676de4aeb3019cd8ced10f129fb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgdog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
index f43928c44b33..153a4d0c5e06 100644
--- a/pkgs/by-name/pg/pgdog/package.nix
+++ b/pkgs/by-name/pg/pgdog/package.nix
@@ -22,16 +22,16 @@ let
 in
 rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "pgdog";
-  version = "0.1.68";
+  version = "0.1.69";
 
   src = fetchFromGitHub {
     owner = "pgdogdev";
     repo = "pgdog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cs1hXr2nuaPE40KXa6XVAVk8uHv2gWo3ehtCgc6Vxc4=";
+    hash = "sha256-qp36QVxn8lBcIVtBJPkumsgSxWGlIvr+7dOAt62FNi8=";
   };
 
-  cargoHash = "sha256-re6kVoq+gUgNaHtSTtNfQZVgHnU4mY3rfMUbVNI7i1w=";
+  cargoHash = "sha256-afo5bOo+0YQE7d3rWolvj4ap4klAhkYdvTyupAnNfJE=";
 
   # Hardcoded paths for C compiler and linker
   postPatch = ''
