From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jrnl: 4.2 -> 4.6
Date: Tue, 15 Dec 2026 21:57:51 +0000
Message-ID: <602972.patch.4a0ad9a904d0@nixpkgs.nixlore.dev>
In-Reply-To: <602972@nixpkgs.nixlore.dev>
References: <602972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602972/commits/4a0ad9a904d08ed8a36392382c3c07afe3a12a03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jrnl-org/jrnl/compare/v4.2...v4.6

Changelog: https://github.com/jrnl-org/jrnl/releases/tag/v4.6
---
 pkgs/by-name/jr/jrnl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jr/jrnl/package.nix b/pkgs/by-name/jr/jrnl/package.nix
index 03cbb92be203..1e213e25558a 100644
--- a/pkgs/by-name/jr/jrnl/package.nix
+++ b/pkgs/by-name/jr/jrnl/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "jrnl";
-  version = "4.2";
+  version = "4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jrnl-org";
     repo = "jrnl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x0JoYJzD6RnuHbRsQMgrhHsNW6nVEVeoDjtPop2eg+w=";
+    hash = "sha256-g75/XY5ET09z87yogI2Jd3kRvexxBxulQdus+OjT0ck=";
   };
 
   postPatch = ''
