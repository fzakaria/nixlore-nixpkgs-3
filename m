From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cinny-desktop: 5.0.2 -> 5.0.3
Date: Thu, 17 Dec 2026 15:05:06 +0000
Message-ID: <603808.patch.1676778d4ce2@nixpkgs.nixlore.dev>
In-Reply-To: <603808@nixpkgs.nixlore.dev>
References: <603808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603808/commits/1676778d4ce28886f39f90944cfd5d938f2c3a04
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217150506.3t4Czt-_xizHNpLsPjLHeMfGuDV9N0sG0hZmiMiD0_g@z>

Changelog: https://github.com/cinnyapp/cinny-desktop/releases/tag/v5.0.3
---
 pkgs/by-name/ci/cinny-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 6db8211f534b..16ff755a7d42 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -21,18 +21,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cinny-desktop";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3Dsi7SC09hVovv/VX4OJ97pXvge15Gevnfg+0uQTBa4=";
+    hash = "sha256-V/8IqlnCwVxCvrZQrPWiabzWgT2qX7Blnj367NNHnqM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src-tauri";
 
-  cargoHash = "sha256-3FGOkBq+gZdWqqckvM7uAygX202KMXLjJrnvmgW+ns4=";
+  cargoHash = "sha256-iWvcMzEMqEfxmhx2nfNbddQ+uwKuEKXLdk8L98YV2/U=";
 
   postPatch =
     let
