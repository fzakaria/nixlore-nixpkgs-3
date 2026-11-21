From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] rmatrix: 0.4.0 -> 0.5.0
Date: Sat, 21 Nov 2026 12:32:42 +0000
Message-ID: <591265.patch.82b24a71d3d7@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/82b24a71d3d7678dcec9e7d9d42551316688a58b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmatrix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rm/rmatrix/package.nix b/pkgs/by-name/rm/rmatrix/package.nix
index 0ba18cf03457..e3d83bd400aa 100644
--- a/pkgs/by-name/rm/rmatrix/package.nix
+++ b/pkgs/by-name/rm/rmatrix/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rmatrix";
-  version = "0.4.0";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Tripstack-Corp";
     repo = "rmatrix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l1sL2uiLsXj9FXNIXJFUMd9WKHrTNBJvOsuaZSRL84A=";
+    hash = "sha256-DcnCCBiOAxhqvcaa/oG8+nDECT9Z8lJ79QAYA3nXcbk=";
   };
 
-  cargoHash = "sha256-IuV1/DdowSGoxzXUHyR3DLwmvRdGidrZPfTketjxLz8=";
+  cargoHash = "sha256-JtFNmvqgKyyQY1UfgBB0r36kVuOROr9Gmmdk0pxgyFA=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
