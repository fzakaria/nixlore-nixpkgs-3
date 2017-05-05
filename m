From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.phpserialize: clarify test situation
Date: Fri, 05 May 2017 05:10:25 +0000
Message-ID: <25521.patch.b30272eeb56e@nixpkgs.nixlore.dev>
In-Reply-To: <25521@nixpkgs.nixlore.dev>
References: <25521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25521/commits/b30272eeb56e0d24a8461657593e69875125559a
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phpserialize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/phpserialize/default.nix b/pkgs/development/python-modules/phpserialize/default.nix
index 2e29d8390350..57dd687604db 100644
--- a/pkgs/development/python-modules/phpserialize/default.nix
+++ b/pkgs/development/python-modules/phpserialize/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     sha256 = "19qgkb9z4zjbjxlpwh2w6pxkz2j3iymnydi69jl0jg905lqjsrxz";
   };
 
-  # PyPI source tarball doesn't contain the tests
+  # project does not have tests at the moment
   doCheck = false;
 
   meta = {
