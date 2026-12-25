From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.markdown: 3.11.4 -> 3.11.5
Date: Fri, 25 Dec 2026 20:45:33 +0000
Message-ID: <607377.patch.33dd4c55010b@nixpkgs.nixlore.dev>
In-Reply-To: <607377@nixpkgs.nixlore.dev>
References: <607377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607377/commits/33dd4c55010b2d452ecfbae1580dc008e845fd2f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-Markdown/markdown/compare/3.11.4...3.11.5

Changelog: https://github.com/Python-Markdown/markdown/blob/3.11.5/docs/changelog.md
---
 pkgs/development/python-modules/markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
index 16357ad4eec9..5c1108130206 100644
--- a/pkgs/development/python-modules/markdown/default.nix
+++ b/pkgs/development/python-modules/markdown/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "markdown";
-  version = "3.11.4";
+  version = "3.11.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-Markdown";
     repo = "markdown";
     tag = finalAttrs.version;
-    hash = "sha256-c0k64/gaYo+gqN3KuI8RH6/eS4domUcz35GaCo5YjJA=";
+    hash = "sha256-GD7EY7c9jx2hy6Wnr5fU8V9GzcGcN4X9TxLlSdar4b4=";
   };
 
   build-system = [ setuptools ];
