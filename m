From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] drupal: 12.0.0 -> 12.0.1
Date: Sat, 21 Nov 2026 12:32:36 +0000
Message-ID: <591265.patch.58b052f0f3c8@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/58b052f0f3c8c49eb18515c9b60baffe056780ec
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drupal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index e7d9a7c52dbf..2959a13d3948 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,18 +8,18 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "12.0.0";
+  version = "12.0.1";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-xvX+ynU8WKQFO64pMDzZd42ojWDuydHBh+NAMczS6xQ=";
+    hash = "sha256-oHJ9/1/lnLZKjINNF0RjkksKof0KsdDPGZG5aXHDrSs=";
   };
 
   composerNoPlugins = false;
-  vendorHash = "sha256-X6hsT6K2+eg2ePy+PXnv6F5zEzJZUnRDSk2NOUk2tSY=";
+  vendorHash = "sha256-O23BAXiX5koiXWfNZJ9GRLOmu0FXMlqHIsnafSuisuY=";
 
   passthru = {
     tests = {
