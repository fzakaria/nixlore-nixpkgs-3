From: "David Sferruzza" <david.sferruzza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update psutil to 2.2.0
Date: Sun, 01 Feb 2015 22:31:34 +0000
Message-ID: <6092.patch.9a33087a3dda@nixpkgs.nixlore.dev>
In-Reply-To: <6092@nixpkgs.nixlore.dev>
References: <6092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6092/commits/9a33087a3ddacec4dbc5a218d9a208d254d18660
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf4ebb00fd28..c6c61c9854e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7481,11 +7481,11 @@ let
 
   psutil = buildPythonPackage rec {
     name = "psutil-${version}";
-    version = "2.1.1";
+    version = "2.2.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/psutil/${name}.tar.gz";
-      sha256 = "14smqj57yjrm6hjz5n2annkgv0kmxckdhqvfx784f4d4lr52m0dz";
+      sha256 = "088msr52k4zrrrg649hj1xfsk8svm07ajvw0rg8ip6fhrbkwjp5i";
     };
 
     # failed tests: https://code.google.com/p/psutil/issues/detail?id=434
