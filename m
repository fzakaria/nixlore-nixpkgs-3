From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.17.0 -> 1.18.2
Date: Mon, 28 Dec 2026 03:50:12 +0000
Message-ID: <608334.patch.1a859f05fb2e@nixpkgs.nixlore.dev>
In-Reply-To: <608334@nixpkgs.nixlore.dev>
References: <608334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608334/commits/1a859f05fb2ede7b74fa3a05a3f176a2213a6f10
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/turbohtml/compare/1.17.0...1.18.2

Changelog: https://github.com/tox-dev/turbohtml/blob/1.18.2/docs/changelog.rst
---
 pkgs/development/python-modules/turbohtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index 97f53c37dad2..10b1a7c270c2 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -30,14 +30,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.17.0";
+  version = "1.18.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-R8eQ8J1I+Z2hzzuUhfqe/HMwaGacpv3eJ/fEbChPFPk=";
+    hash = "sha256-RW5Dk28zx2jgC+4ymagc5HZZFcQJpJfWymGxc+zmF/Q=";
   };
 
   postPatch = ''
