From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.simplekml: correct description
Date: Wed, 21 Nov 2018 14:35:11 +0000
Message-ID: <50883.patch.45d9336d5c15@nixpkgs.nixlore.dev>
In-Reply-To: <50883@nixpkgs.nixlore.dev>
References: <50883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50883/commits/45d9336d5c156c3e5b56203c5b9590cdb2fb4887
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplekml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/simplekml/default.nix b/pkgs/development/python-modules/simplekml/default.nix
index 6cfc95684375..d97c1b0c9638 100644
--- a/pkgs/development/python-modules/simplekml/default.nix
+++ b/pkgs/development/python-modules/simplekml/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   doCheck = false; # no tests are defined in 1.3.1
 
   meta = with lib; {
-    description = "Simplekml is a python package which enables you to generate KML with as little effort as possible.";
+    description = "Generate KML with as little effort as possible";
     homepage =  https://readthedocs.org/projects/simplekml/;
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ rvolosatovs ];
