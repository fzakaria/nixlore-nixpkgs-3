From: "Ralph Seichter" <ralph@seichter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stown: 1.2.1 -> 1.3.1
Date: Fri, 11 Dec 2026 20:14:57 +0000
Message-ID: <600998.patch.016d9b19395b@nixpkgs.nixlore.dev>
In-Reply-To: <600998@nixpkgs.nixlore.dev>
References: <600998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600998/commits/016d9b19395b2f09b484fa18b016b3275a0ed25a
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update by maintainer, manually triggered.

Signed-off-by: Ralph Seichter <github@seichter.de>
---
 pkgs/by-name/st/stown/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
index 7c8458f61a50..ec5374d30fa0 100644
--- a/pkgs/by-name/st/stown/package.nix
+++ b/pkgs/by-name/st/stown/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "1.2.1";
+  version = "1.3.1";
 in
 python3Packages.buildPythonApplication {
   pname = "stown";
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication {
     owner = "rseichter";
     repo = "stown";
     tag = version;
-    hash = "sha256-B3gNFVeMRvN+bqBNCBLU1YqjGVz9wCbHUknWTTU8S6A=";
+    hash = "sha256-B3INefRtae4o9sN1RCccWgEdFQWWux/q3H+BZiBfGpE=";
   };
 
   build-system = [
