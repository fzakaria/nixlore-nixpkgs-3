From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] autobrr: 1.93.0 -> 1.94.0
Date: Thu, 24 Dec 2026 09:42:28 +0000
Message-ID: <606832.patch.a7e918239b01@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/a7e918239b01bc96e10edd278c7ca02969b9e3ab
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f57ef1b0edda25bdf490dfa3107e2108b883e975)
---
 pkgs/by-name/au/autobrr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index b418dd5609e9..eac061305fff 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -18,16 +18,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "autobrr";
-  version = "1.93.0";
+  version = "1.94.0";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "autobrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ZZvX4V8UVZVhyoMFTFHF6WBJ3qwpNswtSKeInBojhY=";
+    hash = "sha256-OUoMdBavMZMFxb70llDF/7lV0kVeRrT6FgzX21Vpl+w=";
   };
 
-  vendorHash = "sha256-mLlO+6JQtiwBibqUxc9MsZ//LqQlRS2ICtPozr7JevY=";
+  vendorHash = "sha256-3jN6i88qocG07Vh3kApmdxpy0lKtMEmdI2zxcHL4L5Q=";
 
   excludedPackages = [
     "cmd/autobrr-desktop"
@@ -80,7 +80,7 @@ buildGoModule (finalAttrs: {
           ;
         inherit pnpm;
         fetcherVersion = 5;
-        hash = "sha256-0xD5qTGnGarCT4zWAvnAdmYGPCiuSjzwCflFFN7WDvc=";
+        hash = "sha256-nWeIqNChWgNOcqQx6kKKxTzivhBQKY8ic9fhfrnScFg=";
       };
 
       installPhase = ''
