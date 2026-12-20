From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_displaycal:_3.10.0_=E2=86=92_3.10.1?=
Date: Sun, 20 Dec 2026 16:56:47 +0000
Message-ID: <605121.patch.cb1c928d58d6@nixpkgs.nixlore.dev>
In-Reply-To: <605121@nixpkgs.nixlore.dev>
References: <605121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605121/commits/cb1c928d58d6c8bb19354200ace73590b3660743
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220165647.wxd05y-4OgWiTqBxYec7X15lsW7Zr8A9yZVmRyEr3ZM@z>

---
 pkgs/by-name/di/displaycal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/displaycal/package.nix b/pkgs/by-name/di/displaycal/package.nix
index a5f914b0a51c..9a90f427ef2e 100644
--- a/pkgs/by-name/di/displaycal/package.nix
+++ b/pkgs/by-name/di/displaycal/package.nix
@@ -16,13 +16,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "displaycal";
-  version = "3.10.0";
+  version = "3.10.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "displaycal";
     inherit (finalAttrs) version;
-    hash = "sha256-/esFzri6Hzx1Jpxp7pxMo5dXR1lqsNzQ4QZEEH0IPOE=";
+    hash = "sha256-6Q/5ZUjssd6Qh9OxbCEhJQDGA1srQPAVM05047uE0KI=";
   };
 
   nativeBuildInputs = [
@@ -45,7 +45,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pychromecast
     pyglet
     pyqtgraph
-    pyside6
+    pyside6-essentials
     pyyaml
     send2trash
     zeroconf
