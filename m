From: "Ralph Seichter" <ralph@seichter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] stown: 1.2.1 -> 1.3.1
Date: Sun, 11 Jan 2026 05:18:38 +0000
Message-ID: <478929.patch.337573f644e7@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/337573f644e7b425b22ba988a1b27cc1ac176f02
X-GitHub-Login: DeimElias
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
