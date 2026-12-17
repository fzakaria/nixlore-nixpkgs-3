From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-sdk: 3.49.0 -> 3.52.0
Date: Thu, 17 Dec 2026 07:38:48 +0000
Message-ID: <603556.patch.4236811ba950@nixpkgs.nixlore.dev>
In-Reply-To: <603556@nixpkgs.nixlore.dev>
References: <603556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603556/commits/4236811ba9508fac7915b08ccb2a05c9b6e550c6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slackapi/python-slack-sdk/compare/v3.49.0...v3.52.0

Changelog: https://github.com/slackapi/python-slack-sdk/releases/tag/v3.52.0
---
 pkgs/development/python-modules/slack-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 37131f3f4a4d..997a9f340495 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "slack-sdk";
-  version = "3.49.0";
+  version = "3.52.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "python-slack-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PxWDxC1Ny/PlIl3u50qO1hFDTKuTH6hPNaza+OhESoM=";
+    hash = "sha256-Bt79ox5w7YzyKa554xYyMRbmjbEjjZQtQzWgBGAiL0s=";
   };
 
   build-system = [ setuptools ];
