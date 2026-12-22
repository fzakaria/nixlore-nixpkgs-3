From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 3.2.1 -> 3.2.8
Date: Tue, 22 Dec 2026 02:49:25 +0000
Message-ID: <605827.patch.d851c9a2b8db@nixpkgs.nixlore.dev>
In-Reply-To: <605827@nixpkgs.nixlore.dev>
References: <605827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605827/commits/d851c9a2b8db0edff7723f12fdad964864bb7c2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index 8913d0083a38..975322faab94 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "3.2.1";
+  version = "3.2.8";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tgtja0cdQdur2ui5TDgXiyy50dGAwV375FVzPFxCd4c=";
+    hash = "sha256-38Uzt99ouu7sp6dL+/p5uGlgqlZEkVIMm9R4xO5eb6A=";
   };
 
-  cargoHash = "sha256-WDJBcOER2/G0O6lcYPTORKnWySHllj+MJLgUvI7xZKg=";
+  cargoHash = "sha256-mpClK5de4Dnh73ubveRNy+EkmfJ4hZRa5RnMKNgzzJw=";
 
   postPatch = ''
     # Set SSL_CERT_FILE again after clearing the environment in these test, otherwise they fail
