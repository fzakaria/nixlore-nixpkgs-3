From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytube: 16.2.1 -> 17.0.0
Date: Fri, 25 Dec 2026 21:30:44 +0000
Message-ID: <607404.patch.40459c83aa14@nixpkgs.nixlore.dev>
In-Reply-To: <607404@nixpkgs.nixlore.dev>
References: <607404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607404/commits/40459c83aa141a40492616c1967a4362cafaecaa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytube/pytube/compare/v16.2.1...v17.0.0

Changelog: https://github.com/pytube/pytube/releases/tag/v17.0.0
---
 pkgs/development/python-modules/pytube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytube/default.nix b/pkgs/development/python-modules/pytube/default.nix
index 4be2f2734a77..87baece5874b 100644
--- a/pkgs/development/python-modules/pytube/default.nix
+++ b/pkgs/development/python-modules/pytube/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pytube";
-  version = "16.2.1";
+  version = "17.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytube";
     repo = "pytube";
     tag = "v${version}";
-    hash = "sha256-IwrPlOBKgiaRD4zG7Ib/Om/TfxjV8PFKX58epvprA/k=";
+    hash = "sha256-HX5Oxdg5A4QVGuaPC1NuFHX76qeq+68AkTVNIKuWPS0=";
   };
 
   build-system = [ setuptools ];
