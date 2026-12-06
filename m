From: "Rob Cieri" <robertcieri2017@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glab-tui: 0.9.1 -> 0.10.0
Date: Sun, 06 Dec 2026 02:24:17 +0000
Message-ID: <598174.patch.ad7fbcb612bf@nixpkgs.nixlore.dev>
In-Reply-To: <598174@nixpkgs.nixlore.dev>
References: <598174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598174/commits/ad7fbcb612bf380864c34b9db78bdac88af22ac9
X-GitHub-Login: rcieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206022417.j1eZdVLOXd7R9HYBZQDgaAT5_OWqNNzEYZLF71DDca8@z>

---
 pkgs/by-name/gl/glab-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab-tui/package.nix b/pkgs/by-name/gl/glab-tui/package.nix
index 1bba3bad6a0a..af25e37098e9 100644
--- a/pkgs/by-name/gl/glab-tui/package.nix
+++ b/pkgs/by-name/gl/glab-tui/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "glab-tui";
-  version = "0.9.1";
+  version = "0.10.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rcieri";
     repo = "glab-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F8uBKQSSOMCWc2zahFbOdLculEJ4g80kLVj9y0JrPOM=";
+    hash = "sha256-9NwXVgQi2gNMac9qxcXg2bt1JXi83Xr6lHBUz5A5f7w=";
   };
 
-  cargoHash = "sha256-Yev+34z2bTSXxspUn+vyEqyz2Yz+XulBrXG6avaI5bM=";
+  cargoHash = "sha256-r8L4i2ZHhaktPHVWE0VWWUNmzXJ2M7fOLwdAYJkKd5w=";
 
   nativeBuildInputs = [
     makeWrapper
