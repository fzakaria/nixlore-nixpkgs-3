From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oblogout: mark as unstable
Date: Tue, 18 Oct 2016 23:44:56 +0000
Message-ID: <19667.patch.d4fcfb5f4bb5@nixpkgs.nixlore.dev>
In-Reply-To: <19667@nixpkgs.nixlore.dev>
References: <19667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19667/commits/d4fcfb5f4bb5c7c3255631a3f7bd591578d2723d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/oblogout/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/oblogout/default.nix b/pkgs/tools/X11/oblogout/default.nix
index 5b4a7a5daa59..26bb32b17b0c 100644
--- a/pkgs/tools/X11/oblogout/default.nix
+++ b/pkgs/tools/X11/oblogout/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, intltool, file, pythonPackages, cairo }:
 
 pythonPackages.buildPythonApplication rec {
-  name = "oblogout-${version}";
+  name = "oblogout-unstable-${version}";
   version = "2009-11-18";
 
   src = fetchFromGitHub {
