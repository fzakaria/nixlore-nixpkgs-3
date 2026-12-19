From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] python3Packages.pysqueezebox: 0.14.0 -> 0.14.2
Date: Sat, 19 Dec 2026 22:23:47 +0000
Message-ID: <604828.patch.7aef972d511b@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/7aef972d511b4be59aeb874baba7d78439685b39
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222347.FuZO6UYWYADrkql8qcSDb9LukzOzrJcAejDPY9GGaxg@z>

Diff: https://github.com/rajlaud/pysqueezebox/compare/v0.14.0...v0.14.2

Changelog: https://github.com/rajlaud/pysqueezebox/releases/tag/v0.14.2
---
 pkgs/development/python-modules/pysqueezebox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
index bb35803e25cb..1d67e160fe54 100644
--- a/pkgs/development/python-modules/pysqueezebox/default.nix
+++ b/pkgs/development/python-modules/pysqueezebox/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pysqueezebox";
-  version = "0.14.0";
+  version = "0.14.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rajlaud";
     repo = "pysqueezebox";
     tag = "v${version}";
-    hash = "sha256-aJKUgFTAfBZzzhtzklzOCgknk4Yk2i8YPqeVR6/444Q=";
+    hash = "sha256-tyZcEMU3TgPHqfVbuK3IeLIh5Cu3Y40PEU5yAxKUa7c=";
   };
 
   build-system = [ setuptools ];
