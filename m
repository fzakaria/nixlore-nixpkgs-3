From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tombi: 1.11.4 -> 1.12.6
Date: Fri, 25 Dec 2026 14:44:41 +0000
Message-ID: <607243.patch.3c3952686a96@nixpkgs.nixlore.dev>
In-Reply-To: <607243@nixpkgs.nixlore.dev>
References: <607243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607243/commits/3c3952686a96e2ea341e5ba4711cdcfce82d3728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tombi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index b2c75714fc81..56e4da70c110 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tombi";
-  version = "1.11.4";
+  version = "1.12.6";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tombi-toml";
     repo = "tombi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1cffTgZWjr4At/iaJTamncxuuzqKcoxYy1Bk0kj7KXA=";
+    hash = "sha256-k9CLiVr0dUfDR2Tlkx/018ArzaE8oFaBxcRAdFgvd3Y=";
   };
 
   # Tests relies on the presence of network
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package"
     "tombi-cli"
   ];
-  cargoHash = "sha256-eG8j+qYYKoe700ynlECITuuek466c6dCwKI+d9xXMlI=";
+  cargoHash = "sha256-12EssIg614whrXQc1plvNBBKHuZdlzq8yNbZ0dUyaSE=";
 
   postPatch = ''
     substituteInPlace Cargo.toml \
