From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycparser: 3.12 -> 3.13
Date: Fri, 01 Jan 2027 22:57:11 +0000
Message-ID: <610345.patch.836717850068@nixpkgs.nixlore.dev>
In-Reply-To: <610345@nixpkgs.nixlore.dev>
References: <610345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610345/commits/8367178500688c2dff1580b23687cf48f07868be
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eliben/pycparser/compare/release_v3.12...release_v3.13

Changelog: https://github.com/eliben/pycparser/releases/tag/release_v3.13
---
 pkgs/development/python-modules/pycparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
index b939470afa50..b9aa412cd57e 100644
--- a/pkgs/development/python-modules/pycparser/default.nix
+++ b/pkgs/development/python-modules/pycparser/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycparser";
-  version = "3.12";
+  version = "3.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eliben";
     repo = "pycparser";
     tag = "release_v${finalAttrs.version}";
-    hash = "sha256-4FV6EYWFisA0nQaLDJVXLuPG5ttmP37lKACL+aWPtlM=";
+    hash = "sha256-krdJG3y3Pz/vYR30EBqwYSrC2s9zLQbPOEkW9LFA0Gg=";
   };
 
   build-system = [ setuptools ];
