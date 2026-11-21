From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] llmfit: 1.1.26 -> 1.1.27
Date: Sat, 21 Nov 2026 12:32:03 +0000
Message-ID: <591265.patch.832a8acc0036@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/832a8acc00369b1ff3e11cd5f79aadf4f942cac5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmfit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index 09f16225ee9f..61b2e214ee60 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmfit";
-  version = "1.1.26";
+  version = "1.1.27";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AlexsJones";
     repo = "llmfit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KCoqr3N912EFLCQ5b4U79M30Qx1InW3cdG4u2cXBmT4=";
+    hash = "sha256-Wr3foa+5HkVwF23UucjPXtgy3aUiSjwZeL6yTYN+pqA=";
   };
 
-  cargoHash = "sha256-a3K78oCiPApVwLpybqN9nq5s2o7ywMAGWP6XtGChk5M=";
+  cargoHash = "sha256-0sv5mZCcHAE1de0RNPvRprb0SdSqKgEL7D3uYW3q2Ok=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
