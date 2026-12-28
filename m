From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poetry: 2.5.3 -> 2.5.4
Date: Mon, 28 Dec 2026 19:33:31 +0000
Message-ID: <608626.patch.e072a1125ba6@nixpkgs.nixlore.dev>
In-Reply-To: <608626@nixpkgs.nixlore.dev>
References: <608626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608626/commits/e072a1125ba6fae1580e215fa4b73e1b4ecc4fe5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry/compare/2.5.3...2.5.4

Changelog: https://github.com/python-poetry/poetry/blob/2.5.4/CHANGELOG.md
---
 pkgs/by-name/po/poetry/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 09120b6c7ec9..62b8c2c14d86 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "2.5.3";
+  version = "2.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry";
     tag = version;
-    hash = "sha256-1euysW3jNAUcok4O0+G20j9KMgv5Dc18C+CGUKAKCE4=";
+    hash = "sha256-8Yx33lnp1nPNW66LEM4pSuh2H+QR0sFx/cXL3JJ9Ep8=";
   };
 
   build-system = [
