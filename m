From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koito: 0.3.2 -> 0.3.3
Date: Sun, 27 Dec 2026 19:46:32 +0000
Message-ID: <608189.patch.62bdd220b559@nixpkgs.nixlore.dev>
In-Reply-To: <608189@nixpkgs.nixlore.dev>
References: <608189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608189/commits/62bdd220b5592c58e6af442e74a058f501a85162
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 655f6241edab353b4e2177dc788144f42bad974a)
---
 pkgs/by-name/ko/koito/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/koito/package.nix b/pkgs/by-name/ko/koito/package.nix
index b362d1afb143..794447aaa2b6 100644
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
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   };
   __structuredAttrs = true;
 
-  vendorHash = "sha256-W/+ByBlEPd4yIUD/E28q93fz6wYgvhwyBvJL8Fm1lNY=";
+  vendorHash = "sha256-sBFZYvYYcQXl+CQetwzwg7nSpSpPcMM3yx+5J1Wihto=";
 
   nativeBuildInputs = [
     pkg-config
