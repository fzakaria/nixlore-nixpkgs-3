From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.912 -> 2.26.900
Date: Tue, 29 Dec 2026 17:45:06 +0000
Message-ID: <609038.patch.5de5acd6e1c3@nixpkgs.nixlore.dev>
In-Reply-To: <609038@nixpkgs.nixlore.dev>
References: <609038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609038/commits/5de5acd6e1c3874931c51e56aa02b6d901344b02
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.25.912...2.26.900

Changelog: https://github.com/jawah/urllib3.future/blob/2.26.900/CHANGES.rst
---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 962b9674068e..8539744e69c2 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.912";
+  version = "2.26.900";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-CAUPX74XfHn2V1rgvJ7VYlZr5k4Of414w5b69Ppea/E=";
+    hash = "sha256-eVxI3s27wBMzivzphmUa2J7iAvZ1lEUUkSnI61XS0Ko=";
   };
 
   postPatch = ''
