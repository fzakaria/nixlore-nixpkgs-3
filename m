From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgdog: 0.1.66 -> 0.1.68
Date: Mon, 14 Dec 2026 12:13:16 +0000
Message-ID: <602298.patch.20ea9c8059d5@nixpkgs.nixlore.dev>
In-Reply-To: <602298@nixpkgs.nixlore.dev>
References: <602298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602298/commits/20ea9c8059d505b805e0b63a47898c5520039cb4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84aa6621abda612cacd34f81917f6b5f3c719d7b)
---
 pkgs/by-name/pg/pgdog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
index e6702292a1c5..f43928c44b33 100644
--- a/pkgs/by-name/pg/pgdog/package.nix
+++ b/pkgs/by-name/pg/pgdog/package.nix
@@ -22,16 +22,16 @@ let
 in
 rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "pgdog";
-  version = "0.1.66";
+  version = "0.1.68";
 
   src = fetchFromGitHub {
     owner = "pgdogdev";
     repo = "pgdog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O9nIoKGKwYnbLLg4Ms6EDdopyrzwoFdm2s/ujDWm+U4=";
+    hash = "sha256-Cs1hXr2nuaPE40KXa6XVAVk8uHv2gWo3ehtCgc6Vxc4=";
   };
 
-  cargoHash = "sha256-gRMbEVQg/GpA6Pjjdo+hDKRnfX5yBMukr5wc++mM5HY=";
+  cargoHash = "sha256-re6kVoq+gUgNaHtSTtNfQZVgHnU4mY3rfMUbVNI7i1w=";
 
   # Hardcoded paths for C compiler and linker
   postPatch = ''
