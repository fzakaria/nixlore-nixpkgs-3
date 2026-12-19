From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] sqlfluff: 4.6.0 -> 4.6.1
Date: Sat, 19 Dec 2026 09:40:02 +0000
Message-ID: <604580.patch.06edbdf362ed@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/06edbdf362ed8b48108a612fd7e8ed1ecaa0894a
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sqlfluff/sqlfluff/compare/4.6.0...4.6.1

Changelog: https://github.com/sqlfluff/sqlfluff/blob/4.6.1/CHANGELOG.md
---
 pkgs/by-name/sq/sqlfluff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlfluff/package.nix b/pkgs/by-name/sq/sqlfluff/package.nix
index cbc5409b0f7f..32ec2fb4e2c9 100644
--- a/pkgs/by-name/sq/sqlfluff/package.nix
+++ b/pkgs/by-name/sq/sqlfluff/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sqlfluff";
-  version = "4.6.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sqlfluff";
     repo = "sqlfluff";
     tag = finalAttrs.version;
-    hash = "sha256-bcqds4ztHF2eI3Bf+W7FHaP/raWMvfRFIkaKhzRKCQY=";
+    hash = "sha256-pwFl1Z/9/NMdgqrwGoxNaUFDBsi0Sy1v59hHonKfMC4=";
   };
 
   pythonRelaxDeps = [ "click" ];
