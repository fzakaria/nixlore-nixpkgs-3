From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.192.0 -> 1.193.0
Date: Tue, 29 Dec 2026 22:13:25 +0000
Message-ID: <609166.patch.53b74ced8a01@nixpkgs.nixlore.dev>
In-Reply-To: <609166@nixpkgs.nixlore.dev>
References: <609166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609166/commits/53b74ced8a010203654332afef05cb983a1ef39f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qovery/qovery-cli/compare/v1.192.0...v1.193.0

Changelog: https://github.com/Qovery/qovery-cli/releases/tag/v1.193.0
---
 pkgs/by-name/qo/qovery-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index 4d800da972bc..4dacb896ed8d 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.192.0";
+  version = "1.193.0";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y8FTbwk+s6L1KtbA0hA997fF5CyKydf1HMazJXff93w=";
+    hash = "sha256-3x1O6G2HHC2NW+ywDJ/cE+VGytfElcJn4zMrjXfp4bo=";
   };
 
   vendorHash = "sha256-OhVglbCS9IOXzkz6o6WrVFe4KzrSQdxTzpUYzNojHTQ=";
