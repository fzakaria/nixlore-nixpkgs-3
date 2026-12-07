From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibtex-tidy: 1.15.1 -> 1.16.1
Date: Mon, 07 Dec 2026 02:14:51 +0000
Message-ID: <598558.patch.ae28204517e8@nixpkgs.nixlore.dev>
In-Reply-To: <598558@nixpkgs.nixlore.dev>
References: <598558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598558/commits/ae28204517e8755df171cef8b2bee13babffb892
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibtex-tidy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bibtex-tidy/package.nix b/pkgs/by-name/bi/bibtex-tidy/package.nix
index 9f67c7d865ee..3440c05840d0 100644
--- a/pkgs/by-name/bi/bibtex-tidy/package.nix
+++ b/pkgs/by-name/bi/bibtex-tidy/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "bibtex-tidy";
-  version = "1.15.1";
+  version = "1.16.1";
 
   src = fetchFromGitHub {
     owner = "FlamingTempura";
     repo = "bibtex-tidy";
     rev = "v${version}";
-    hash = "sha256-iCdLxQJZsMPRzEAB1uiuxNWu+urrP88Z6qhHQj/xSFs=";
+    hash = "sha256-TVGeYsuMX4N1x+vPwrhoWJF0e8w9x2s/DwmPOgQZank=";
   };
 
-  npmDepsHash = "sha256-0nxqPpKM54MApd6X9/U7Eo/qnr0ya4BXi8OnsWDXha8=";
+  npmDepsHash = "sha256-wP/V72ldXiIILy32wXA3+GZBI/Q86Bewtp0PwNRKf8U=";
 
   passthru.tests = {
     version = testers.testVersion {
