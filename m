From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-java: 1.40.7 -> 1.42.0
Date: Wed, 30 Dec 2026 01:47:00 +0000
Message-ID: <609237.patch.e906594811b4@nixpkgs.nixlore.dev>
In-Reply-To: <609237@nixpkgs.nixlore.dev>
References: <609237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609237/commits/e906594811b4fca42da4197408adb0da25ff16ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
index 50bc30841e13..3fee52f84d0e 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi-java";
-  version = "1.40.7";
+  version = "1.42.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-java";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5J5oT5EMcDbJMFXxO3XzpLZUiQXt0dT846X2AmniMT4=";
+    hash = "sha256-kIw4pn2F0kZV7dbCocA66UDSmNm9kX70h1UPK2rvp4E=";
     fetchSubmodules = true;
   };
 
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   ];
 
   sourceRoot = "source";
-  vendorHash = "sha256-FZscg4+PsrAUNTpRkghVHXsrRJv394B0TRyxVSxRvcA=";
+  vendorHash = "sha256-tN+HaDMeV38hb1s5CdOkYm8B88Jd5Kjv0Gl7pfarry8=";
 
   subPackages = [ "pkg/cmd/pulumi-language-java" ];
 
