From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npb: 1.3.0 -> 1.3.1
Date: Mon, 14 Dec 2026 05:09:53 +0000
Message-ID: <602186.patch.9b1648df2319@nixpkgs.nixlore.dev>
In-Reply-To: <602186@nixpkgs.nixlore.dev>
References: <602186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602186/commits/9b1648df2319ae5262b4c3b0220926302c7945f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
index c0512c29747f..0d9cef6a697b 100644
--- a/pkgs/by-name/np/npb/package.nix
+++ b/pkgs/by-name/np/npb/package.nix
@@ -28,7 +28,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npb";
-  version = "1.3.0";
+  version = "1.3.1";
 
   __structuredAttrs = true;
 
@@ -36,10 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "samestep";
     repo = "npb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kZHn1pAF+Z7TGQutLJEBKQPNfQb7JLw5TpYk9PnZvCQ=";
+    hash = "sha256-g2pRdFLN3w0SKzTJZ0AKSxdkiBAfH+gbWwoxF+ZomGo=";
   };
 
-  cargoHash = "sha256-IZHeD3FdYGzhWWGEcvun/nNe8xh5O6hkcyxn5/zR6C0=";
+  cargoHash = "sha256-kA8jTIRjlAbxvEkdTBnkYt3vQYXc7g70pm/fTaOmDaM=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optional buildCanExecuteHost installShellFiles;
 
