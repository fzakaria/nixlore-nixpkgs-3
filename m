From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] flask-restful: 0.3.5 -> 0.3.6
Date: Fri, 01 Sep 2017 16:39:53 +0000
Message-ID: <28858.patch.4674cd711e28@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/4674cd711e28cd5b1cb1ffb095e1cd0c14b6e624
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c6527284ea8..809eac82ef53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9756,11 +9756,11 @@ in {
 
   flask-restful = buildPythonPackage rec {
     name = "Flask-RESTful-${version}";
-    version = "0.3.5";
+    version = "0.3.6";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/F/Flask-RESTful/${name}.tar.gz";
-      sha256 = "cce4aeff959b571136b5af098bebe7d3deeca7eb1411c4e722ff2c5356ab4c42";
+      sha256 = "01rlvl2iq074ciyn4schmjip7cyplkwkysbb8f610zil06am35ap";
     };
 
     # TypeError: Only byte strings can be passed to C code
