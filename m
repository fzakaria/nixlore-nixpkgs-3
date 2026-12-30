From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.openccu-loom-client: 2026.12.13 -> 2026.12.18
Date: Wed, 30 Dec 2026 19:46:28 +0000
Message-ID: <609552.patch.e263bf79d99e@nixpkgs.nixlore.dev>
In-Reply-To: <609552@nixpkgs.nixlore.dev>
References: <609552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609552/commits/e263bf79d99ec89285744d590d606301f0570a7d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.12.13...2026.12.18

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.12.18/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index fa5415914490..21314b9740d8 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.12.13";
+  version = "2026.12.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-EXHvoNfTBSlc4mKpeXF305NRe3B6MPDylTH6oIphBHo=";
+    hash = "sha256-QY0bHc2BXp4S4E5aEj8/hxGx+Fk2xMWSohmdIaWVk2Q=";
   };
 
   build-system = [ setuptools ];
