From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmi: 2.0.5 -> 2.0.6
Date: Mon, 21 Dec 2026 21:46:10 +0000
Message-ID: <605727.patch.3adc27703333@nixpkgs.nixlore.dev>
In-Reply-To: <605727@nixpkgs.nixlore.dev>
References: <605727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605727/commits/3adc27703333efb9d523b01e8e6e14baf9e07fa7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmi/package.nix b/pkgs/by-name/wa/wasmi/package.nix
index 7c9afc9b4e7c..ec2f52f93218 100644
--- a/pkgs/by-name/wa/wasmi/package.nix
+++ b/pkgs/by-name/wa/wasmi/package.nix
@@ -10,17 +10,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "wasmi";
-  version = "2.0.5";
+  version = "2.0.6";
 
   src = fetchFromGitHub {
     owner = "wasmi-labs";
     repo = "wasmi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a+75e/mWp9ZWvnyDnimbuj2RnNwZKcpLPCQE4WCh3Ec=";
+    hash = "sha256-M+ObkOVBgjYEKqVSBbOwCye7kF/KLR+XYs1NSpGp8ag=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-Uj5l0zNvsVho/04BBVcokQK8MirD8Rf2ZoT7cyY/B0c=";
+  cargoHash = "sha256-DlvJFqAqzsP3Aq2UW+LBG/TdbUqaP6GAucon5A8vZK8=";
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
