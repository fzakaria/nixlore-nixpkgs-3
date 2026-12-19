From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstk: 2.0.0 -> 2.1.3
Date: Sat, 19 Dec 2026 10:31:00 +0000
Message-ID: <604599.patch.970a28dd161c@nixpkgs.nixlore.dev>
In-Reply-To: <604599@nixpkgs.nixlore.dev>
References: <604599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604599/commits/970a28dd161c62e16b1896dfbb8f0b1fcd4c16d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lstk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lstk/package.nix b/pkgs/by-name/ls/lstk/package.nix
index 5eddb46c7c48..ecf974d6a0b5 100644
--- a/pkgs/by-name/ls/lstk/package.nix
+++ b/pkgs/by-name/ls/lstk/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lstk";
-  version = "2.0.0";
+  version = "2.1.3";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "localstack";
     repo = "lstk";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-1obHs1OdLPMa6kamg/oeFZIkt3nOXShk99v+pD6Hp9I=";
+    sha256 = "sha256-pfEwYhanVT3msIXd6gC34KDIJmr5sdGF1jUfigIF+AA=";
   };
 
-  vendorHash = "sha256-oY9HjUhGiS9CKGt808Q8SIKiiT9EGNBswa4nH2os7K8=";
+  vendorHash = "sha256-fh5/OYrZwbpxlJPXiIL8Qyq9jQm+wWFwJr0tuWDEMiE=";
 
   excludedPackages = "test/integration";
 
