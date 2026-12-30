From: "Filip Jani" <54062667+fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] photocraft: 0.24.6 -> 0.25.0
Date: Wed, 30 Dec 2026 11:03:55 +0000
Message-ID: <609389.patch.d24bc17c9167@nixpkgs.nixlore.dev>
In-Reply-To: <609389@nixpkgs.nixlore.dev>
References: <609389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609389/commits/d24bc17c916779e8817e6769fd87b64c58017c12
X-GitHub-Login: fifal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index 163684e73c8d..debcb4c23364 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -34,7 +34,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "photocraft";
-  version = "0.24.6";
+  version = "0.25.0";
 
   __structuredAttrs = true;
 
@@ -42,10 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "photocraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x9Y8LQIQuoEZyIYXjTjbaD26ZWOEqJMDS4jhPA1+wto=";
+    hash = "sha256-HL5nUGanOZSMCJWLvX0vio0rgvwS48ljYu1NSkTD/Xg=";
   };
 
-  cargoHash = "sha256-fsbGGMrBPgFK6iyuF+yccnrzfPFdP7ETSbJn/Ot0BZI=";
+  cargoHash = "sha256-Egjz7yC5KFdGTgNi8PJIfumEj8ygoa8U/sG6Y1k27gQ=";
 
   cargoBuildFlags = [
     "--package=photocraft"
@@ -123,6 +123,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         ofl
         isc
         cc-by-30
+        cc-by-sa-40
         cc0
         bsd3
         # scowl
