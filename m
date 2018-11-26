From: "ryan4729" <ryan4729@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.yattag: add license
Date: Mon, 26 Nov 2018 00:33:12 +0000
Message-ID: <51056.patch.f8e2484f748b@nixpkgs.nixlore.dev>
In-Reply-To: <51056@nixpkgs.nixlore.dev>
References: <51056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51056/commits/f8e2484f748b4d1ad79e8cd16e69aa7c8bce423c
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yattag/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/yattag/default.nix b/pkgs/development/python-modules/yattag/default.nix
index 455293e1d5dd..cd31f7c2d55f 100644
--- a/pkgs/development/python-modules/yattag/default.nix
+++ b/pkgs/development/python-modules/yattag/default.nix
@@ -11,6 +11,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Generate HTML or XML in a pythonic way. Pure python alternative to web template engines. Can fill HTML forms with default values and error messages.";
+    license = [ licenses.lgpl21 ];
     homepage = http://www.yattag.org/;
   };
 }
