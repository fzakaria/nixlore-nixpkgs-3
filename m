From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.18.2 -> 1.19.0
Date: Wed, 30 Dec 2026 20:27:15 +0000
Message-ID: <609561.patch.2d8e011abf32@nixpkgs.nixlore.dev>
In-Reply-To: <609561@nixpkgs.nixlore.dev>
References: <609561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609561/commits/2d8e011abf32971f707a90c363d83bc6a612bc10
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/turbohtml/compare/1.18.2...1.19.0

Changelog: https://github.com/tox-dev/turbohtml/blob/1.19.0/docs/changelog.rst
---
 pkgs/development/python-modules/turbohtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index e1ee8e7bd1d3..5a6f2744205b 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -31,14 +31,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.18.2";
+  version = "1.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-RW5Dk28zx2jgC+4ymagc5HZZFcQJpJfWymGxc+zmF/Q=";
+    hash = "sha256-6CHy9n2PLH8IMcIZsSQcV3bqOCbLBBneylmTYSysISQ=";
   };
 
   postPatch = ''
