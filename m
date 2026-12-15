From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visidata: 3.5 -> 3.5.1
Date: Tue, 15 Dec 2026 08:24:39 +0000
Message-ID: <602682.patch.5b39f01205ad@nixpkgs.nixlore.dev>
In-Reply-To: <602682@nixpkgs.nixlore.dev>
References: <602682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602682/commits/5b39f01205ad06ef801a7888623166c365f4fd23
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/saulpw/visidata/compare/v3.5...v3.5.1

Changelog: https://github.com/saulpw/visidata/blob/v3.5.1/CHANGELOG.md
---
 pkgs/by-name/vi/visidata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
index d8914c8df56c..c9385ceb7b2c 100644
--- a/pkgs/by-name/vi/visidata/package.nix
+++ b/pkgs/by-name/vi/visidata/package.nix
@@ -20,14 +20,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "visidata";
-  version = "3.5";
+  version = "3.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "saulpw";
     repo = "visidata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lvs8BFgHdr51MCFtTbQVK4iFUwn5b5o/L6rmMGwA5To=";
+    hash = "sha256-FMP6Awyti+s5C56nh/Kp5YnDOuf+WC0EPMfgB+OPIDg=";
   };
 
   postPatch = ''
