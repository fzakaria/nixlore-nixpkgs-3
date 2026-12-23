From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2: 2.5.252 -> 2.6.260
Date: Wed, 23 Dec 2026 05:10:36 +0000
Message-ID: <606279.patch.00bafb4747ef@nixpkgs.nixlore.dev>
In-Reply-To: <606279@nixpkgs.nixlore.dev>
References: <606279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606279/commits/00bafb4747ef3a09afaa38919c093a36f08f19c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/h2/h2/package.nix b/pkgs/by-name/h2/h2/package.nix
index fc20c72e456c..f7a1f01c1a4c 100644
--- a/pkgs/by-name/h2/h2/package.nix
+++ b/pkgs/by-name/h2/h2/package.nix
@@ -9,7 +9,7 @@
 
 maven.buildMavenPackage (finalAttrs: {
   pname = "h2";
-  version = "2.5.252";
+  version = "2.6.260";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ maven.buildMavenPackage (finalAttrs: {
     owner = "h2database";
     repo = "h2database";
     tag = "version-${finalAttrs.version}";
-    hash = "sha256-5nzV5g5z9hxavJkOgf5Zi2j9/1iyXVGEluLwrplX2J4=";
+    hash = "sha256-BIoACChINfcc0lQFp08it+RWlUBMwgYDE4DsXx3J5ZI=";
   };
 
   mvnParameters = "-f h2/pom.xml";
