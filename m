From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autobrr: 1.94.0 -> 1.95.0
Date: Sat, 02 Jan 2027 04:32:56 +0000
Message-ID: <610429.patch.4703a2b2a994@nixpkgs.nixlore.dev>
In-Reply-To: <610429@nixpkgs.nixlore.dev>
References: <610429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610429/commits/4703a2b2a994cce36e7b05b3346ac0d6de43e2a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e613b61b68739ea74ef3f2db45a91c23525c7e22)
---
 pkgs/by-name/au/autobrr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index d1bdeff8e5b0..d8d6119a267b 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -18,16 +18,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "autobrr";
-  version = "1.94.0";
+  version = "1.95.0";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "autobrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OUoMdBavMZMFxb70llDF/7lV0kVeRrT6FgzX21Vpl+w=";
+    hash = "sha256-D0LJZs4xhbgV80AYNyWYLKsG6cuTPFw4A3+hOdLb+tY=";
   };
 
-  vendorHash = "sha256-3jN6i88qocG07Vh3kApmdxpy0lKtMEmdI2zxcHL4L5Q=";
+  vendorHash = "sha256-+f1nKvqoA713vRVcwcO2bMfQiYKlSDVKMCSz4+YgPmY=";
 
   excludedPackages = [
     "cmd/autobrr-desktop"
@@ -80,7 +80,7 @@ buildGoModule (finalAttrs: {
           ;
         inherit pnpm;
         fetcherVersion = 5;
-        hash = "sha256-nWeIqNChWgNOcqQx6kKKxTzivhBQKY8ic9fhfrnScFg=";
+        hash = "sha256-0EEZIO+xMkOJWJgGEiYQ0EBj0Gfv52q5GRkrelg6iu0=";
       };
 
       installPhase = ''
