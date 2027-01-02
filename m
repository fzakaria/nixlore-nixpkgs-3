From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.openccu-loom-client: 2026.12.18 -> 2026.12.21
Date: Sat, 02 Jan 2027 05:24:04 +0000
Message-ID: <610441.patch.5be76ada7d8a@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/5be76ada7d8ac5f41d5dca98ec99ebace3cbb529
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.12.18...2026.12.21

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.12.21/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index 21314b9740d8..321ac037d906 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.12.18";
+  version = "2026.12.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-QY0bHc2BXp4S4E5aEj8/hxGx+Fk2xMWSohmdIaWVk2Q=";
+    hash = "sha256-NTTRlSAw30OrhnwvdCjx08QLDJkG93n7X2Q3TU3i9wk=";
   };
 
   build-system = [ setuptools ];
