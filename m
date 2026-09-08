From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybalboa: 1.1.3 -> 1.3.0
Date: Tue, 08 Sep 2026 11:28:31 +0000
Message-ID: <561229.patch.20e37658f23d@nixpkgs.nixlore.dev>
In-Reply-To: <561229@nixpkgs.nixlore.dev>
References: <561229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561229/commits/20e37658f23d52fc53a6b8b3923719c9d5998519
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybalboa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybalboa/default.nix b/pkgs/development/python-modules/pybalboa/default.nix
index 92e63b6d61fc..327bb990e49c 100644
--- a/pkgs/development/python-modules/pybalboa/default.nix
+++ b/pkgs/development/python-modules/pybalboa/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pybalboa";
-  version = "1.1.3";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
