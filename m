From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] koito: 0.3.2 -> 0.3.3
Date: Mon, 28 Dec 2026 00:55:14 +0000
Message-ID: <608285.patch.655f6241edab@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/655f6241edab353b4e2177dc788144f42bad974a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koito/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/koito/package.nix b/pkgs/by-name/ko/koito/package.nix
index ccc6f402ec7d..35d71fedcae9 100644
--- a/pkgs/by-name/ko/koito/package.nix
+++ b/pkgs/by-name/ko/koito/package.nix
@@ -12,12 +12,12 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "koito";
-  version = "0.3.2";
+  version = "0.3.3";
   src = fetchFromGitHub {
     owner = "gabehf";
     repo = "koito";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-z0HeuPYQwkyKkt8K7PKUYseECz2p1C/6UO5sUSxopBQ=";
+    hash = "sha256-vFTTmtdkmh9ZBlZGSzJg+xJNKzWGysRd5GJAhPtQw6Q=";
 
     # Remove when upstream updates to Yarn 4.15
     # https://github.com/gabehf/Koito/blob/main/client/package.json#L44
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
   };
   __structuredAttrs = true;
 
-  vendorHash = "sha256-W/+ByBlEPd4yIUD/E28q93fz6wYgvhwyBvJL8Fm1lNY=";
+  vendorHash = "sha256-sBFZYvYYcQXl+CQetwzwg7nSpSpPcMM3yx+5J1Wihto=";
 
   nativeBuildInputs = [
     pkg-config
