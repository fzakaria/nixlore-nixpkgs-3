From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-java: 1.40.5 -> 1.40.7
Date: Thu, 17 Dec 2026 18:02:41 +0000
Message-ID: <603868.patch.0d2f47ab8426@nixpkgs.nixlore.dev>
In-Reply-To: <603868@nixpkgs.nixlore.dev>
References: <603868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603868/commits/0d2f47ab8426c10f69b55d3514644d3e837ed416
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
index d7b8d0a31e6d..50bc30841e13 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi-java";
-  version = "1.40.5";
+  version = "1.40.7";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-java";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gUSPQDSRz2XRAUu/q8ynez2ir9bQvBeArtLwH2EtYPg=";
+    hash = "sha256-5J5oT5EMcDbJMFXxO3XzpLZUiQXt0dT846X2AmniMT4=";
     fetchSubmodules = true;
   };
 
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   ];
 
   sourceRoot = "source";
-  vendorHash = "sha256-zkxgmxq8aStjon2DlReXt//4YdZcffj4qXRRnIbBGSY=";
+  vendorHash = "sha256-FZscg4+PsrAUNTpRkghVHXsrRJv394B0TRyxVSxRvcA=";
 
   subPackages = [ "pkg/cmd/pulumi-language-java" ];
 
