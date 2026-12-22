From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miller: 6.24.0 -> 6.25.0
Date: Tue, 22 Dec 2026 08:22:44 +0000
Message-ID: <605908.patch.868ce88fb55f@nixpkgs.nixlore.dev>
In-Reply-To: <605908@nixpkgs.nixlore.dev>
References: <605908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605908/commits/868ce88fb55fb0e8050737c19040da1f1a439423
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/johnkerl/miller/compare/v6.24.0...v6.25.0

Changelog: https://github.com/johnkerl/miller/releases/tag/v6.25.0
---
 pkgs/by-name/mi/miller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miller/package.nix b/pkgs/by-name/mi/miller/package.nix
index f09fd099be2e..6d37b4500a59 100644
--- a/pkgs/by-name/mi/miller/package.nix
+++ b/pkgs/by-name/mi/miller/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "miller";
-  version = "6.24.0";
+  version = "6.25.0";
 
   src = fetchFromGitHub {
     owner = "johnkerl";
     repo = "miller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FtqmGsL7L4JH0mebidqEQrxtc9C69o8bkCRhjN1Anzk=";
+    hash = "sha256-3fEg0DfCDK+4juHRzWO1rbWxu6zkwlEhVU4WOOl3dJY=";
   };
 
   outputs = [
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     "man"
   ];
 
-  vendorHash = "sha256-Y4IfqkFBSu/5L/3HKXpZEcuyk8Gb9GM/OqZEU4E2574=";
+  vendorHash = "sha256-gBoiHx1s67loJSqG3DrtaE/b0WDJXmxYTqz5AMR9ndo=";
 
   subPackages = [ "cmd/mlr" ];
 
