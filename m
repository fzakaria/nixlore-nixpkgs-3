From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.hidapi: 0.7.99.post12 -> 0.7.99.post15
Date: Sun, 02 Oct 2016 22:08:54 +0000
Message-ID: <19178.patch.9f7c84b8f5e6@nixpkgs.nixlore.dev>
In-Reply-To: <19178@nixpkgs.nixlore.dev>
References: <19178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19178/commits/9f7c84b8f5e63112bc5172072a97796569634be6
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ba366dd909d..ef012e9af291 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29405,12 +29405,12 @@ in modules // {
   };
 
   hidapi = buildPythonPackage rec{
-    version = "0.7.99.post12";
+    version = "0.7.99.post15";
     name = "hidapi-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/h/hidapi/${name}.tar.gz";
-      sha256 = "1jaj0y5vn5yk033q01wacsz379mf3sy66d6gz072ycfr5rahcp59";
+      sha256 = "09wlr1d7mx80974bsq62j4pk80234jgl7ip4br0y43q6999dpcr0";
     };
 
     propagatedBuildInputs = with self; [ pkgs.libusb1 pkgs.udev cython ];
