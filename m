From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/74] python3Packages.pytube: 17.0.0 -> 17.1.0
Date: Thu, 31 Dec 2026 04:00:09 +0000
Message-ID: <609704.patch.10cd6302838a@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/10cd6302838a1258a4d15897e806e8d0e2a10e74
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytube/pytube/compare/v17.0.0...v17.1.0

Changelog: https://github.com/pytube/pytube/releases/tag/v17.1.0
---
 pkgs/development/python-modules/pytube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytube/default.nix b/pkgs/development/python-modules/pytube/default.nix
index b756e172fd6b..8a1292884969 100644
--- a/pkgs/development/python-modules/pytube/default.nix
+++ b/pkgs/development/python-modules/pytube/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytube";
-  version = "17.0.0";
+  version = "17.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytube";
     repo = "pytube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HX5Oxdg5A4QVGuaPC1NuFHX76qeq+68AkTVNIKuWPS0=";
+    hash = "sha256-r6C9TpRvG1RiuLYAZtN8rJdC/TtrAd3mDkmcEATqSlo=";
   };
 
   build-system = [ setuptools ];
