From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cell: 0.5.3 -> 0.6.0
Date: Thu, 24 Dec 2026 13:16:47 +0000
Message-ID: <606912.patch.394807ce6420@nixpkgs.nixlore.dev>
In-Reply-To: <606912@nixpkgs.nixlore.dev>
References: <606912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606912/commits/394807ce64200248b858702f89459539151cb659
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cell/package.nix b/pkgs/by-name/ce/cell/package.nix
index f49eb6c3c1a9..2e78d419bfc3 100644
--- a/pkgs/by-name/ce/cell/package.nix
+++ b/pkgs/by-name/ce/cell/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cell";
-  version = "0.5.3";
+  version = "0.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "garritfra";
     repo = "cell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/YQLZUBdIejMoCvXCbJDby5DSyU+sxjqVJ8hCH6RUPA=";
+    hash = "sha256-BYdp+TaQRGOgv1Ix0p0kiLYf8WkYUc5u6kZ9NnRsn+E=";
   };
 
-  cargoHash = "sha256-pUVrZw1SVQU93a577pUb1hIufgVluSPp12U2AvoR1nc=";
+  cargoHash = "sha256-YUfujh7FPg8TRL7SbAVyLt7Jv/CKCPshjmAGOJyKVos=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
