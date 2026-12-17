From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: 0.55.4 -> 0.55.10
Date: Thu, 17 Dec 2026 19:13:09 +0000
Message-ID: <603894.patch.526c0cec2e9c@nixpkgs.nixlore.dev>
In-Reply-To: <603894@nixpkgs.nixlore.dev>
References: <603894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603894/commits/526c0cec2e9c1555fc4f170a570d183c696991ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index c9709305de6e..a41b8327b52e 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -21,18 +21,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.55.4";
+  version = "0.55.10";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vDuHefIIQhVw453szPx1Wlg2lmKb5zGrkM0KIUzx9Z0=";
+    hash = "sha256-Ae+qdsVDyP3+YKqX9zqgfuFsKHsXdMcaiGdHuo20Prw=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-5Lp2w3mqOYX+xLvNBK43L1DaHKnLKqaVDlEKBiFjYEI=";
+  cargoHash = "sha256-8gzDKdJv+P08XacQYsXvXgosiyTOBPMAZSIvY/in/yo=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
