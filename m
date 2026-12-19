From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] python3Packages.arcam-fmj: 3.2.0 -> 3.3.0
Date: Sat, 19 Dec 2026 22:23:41 +0000
Message-ID: <604828.patch.b713f7afb69f@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/b713f7afb69ffb483fe21c6883f66306df3488ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222341.UeQkwcfZJIzNGup96x4miL2xkS6f-ESF3FRYA4K0WY8@z>

Diff: https://github.com/elupus/arcam_fmj/compare/3.2.0...3.3.0

Changelog: https://github.com/elupus/arcam_fmj/releases/tag/3.3.0
---
 pkgs/development/python-modules/arcam-fmj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
index 47f342115e2d..24255de25dc2 100644
--- a/pkgs/development/python-modules/arcam-fmj/default.nix
+++ b/pkgs/development/python-modules/arcam-fmj/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arcam-fmj";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "arcam_fmj";
     tag = finalAttrs.version;
-    hash = "sha256-joEgIGIT9IFbSJCLyJkdS3tMrxETvQDie3/w0ILZdAA=";
+    hash = "sha256-1dYTq8RMt1KqaQN5lUcWH4jYuFxhhoVx4Q1lBq7k22E=";
   };
 
   build-system = [
