From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] python3Packages.alexapy: 1.40.0 -> 1.40.1
Date: Wed, 30 Sep 2026 16:36:51 +0000
Message-ID: <568727.patch.d907424407ed@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/d907424407ed0e0ba6f0daaa0dfd7cb976216c5f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/keatontaylor/alexapy/-/compare/v1.40.0...1.40.1

Changelog: https://gitlab.com/keatontaylor/alexapy/-/blob/v1.40.1/CHANGELOG.md
---
 pkgs/development/python-modules/alexapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index f9747f751ca7..a099dbc590b0 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alexapy";
-  version = "1.40.0";
+  version = "1.40.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-724euigfnJw4rojPEGnztPanf+0FIKRI9mQtaJTVXf0=";
+    hash = "sha256-jnqE41eL3SHOpSb6q97yGVkr8k+aEsr9lr0EfcOMffE=";
   };
 
   pythonRelaxDeps = [ "aiofiles" ];
