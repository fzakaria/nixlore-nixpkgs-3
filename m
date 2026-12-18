From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/92] cinny-desktop: 5.0.2 -> 5.0.3
Date: Fri, 18 Dec 2026 20:42:52 +0000
Message-ID: <604396.patch.a3ae76c3af24@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/a3ae76c3af2424d895a237b5259aafc3ebd85237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cinnyapp/cinny-desktop/releases/tag/v5.0.3
(cherry picked from commit 1676778d4ce28886f39f90944cfd5d938f2c3a04)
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
