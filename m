From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-index-unwrapped: 0.1.11 -> 0.1.12
Date: Wed, 16 Dec 2026 21:09:53 +0000
Message-ID: <603408.patch.db37d4656ead@nixpkgs.nixlore.dev>
In-Reply-To: <603408@nixpkgs.nixlore.dev>
References: <603408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603408/commits/db37d4656ead272e217be48e3ff086e81e189913
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-6.2-sol
(cherry picked from commit 41dbf2c22160f29097fcd172a172e37590d15c09)
---
 pkgs/by-name/ni/nix-index-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-index-unwrapped/package.nix b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
index d17784ddf517..fcd4ee532de7 100644
--- a/pkgs/by-name/ni/nix-index-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-index";
-  version = "0.1.11";
+  version = "0.1.12";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "NixOS";
     repo = "nix-index";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yl/acohrgP0C5w4eozNcWcpCGhmMMjFbzgHsKwXKw00=";
+    hash = "sha256-PlKiItMXd3vvJ+cJ++qkv1x+/NLnJOfL8I6TiVue0eM=";
   };
 
-  cargoHash = "sha256-EJbNptLskphe+xfI8oQ0DVUx6y4dO52eeuPiG6FSQbI=";
+  cargoHash = "sha256-5dc7AazqAnI0wwLTUS5slAP45cwJQMSVRYg6SBlnOao=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
