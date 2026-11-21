From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] yggdrasil-ng: 0.3.2 -> 0.3.3
Date: Sat, 21 Nov 2026 12:32:47 +0000
Message-ID: <591265.patch.238453044e3a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/238453044e3ab5218862307b0e105534de369cac
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/yggdrasil-ng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yg/yggdrasil-ng/package.nix b/pkgs/by-name/yg/yggdrasil-ng/package.nix
index 2d04e4491453..3dd0a772eee6 100644
--- a/pkgs/by-name/yg/yggdrasil-ng/package.nix
+++ b/pkgs/by-name/yg/yggdrasil-ng/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (oldAttrs: {
   pname = "yggdrasil-ng";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "Revertron";
     repo = "Yggdrasil-ng";
     tag = "v${oldAttrs.version}";
-    hash = "sha256-UAux898QNT+2EyU4oLJZjmPZmHvv81SyHhx24uV+UeA=";
+    hash = "sha256-F41lJeFzy4c4ZrDFK7Z8VvK2fPv9CRYSRTi/6sl/GPw=";
   };
 
-  cargoHash = "sha256-wcfMhqQXkHxqPXoZC6jWdtjpEcF/LHG9eOvckJFB6Ok=";
+  cargoHash = "sha256-4kNWYPqDUtq/XNzd6CbFmgbD76XPU8NTig9sBPvj5Lw=";
 
   __structuredAttrs = true;
 
