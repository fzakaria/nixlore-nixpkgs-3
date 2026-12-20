From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_displaycal:_3.10.1_=E2=86=92_3.10.2?=
Date: Sun, 20 Dec 2026 16:56:48 +0000
Message-ID: <605121.patch.d95add549c87@nixpkgs.nixlore.dev>
In-Reply-To: <605121@nixpkgs.nixlore.dev>
References: <605121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605121/commits/d95add549c8727afd41524a0d5bf467973236f16
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/displaycal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/displaycal/package.nix b/pkgs/by-name/di/displaycal/package.nix
index 9a90f427ef2e..218843694509 100644
--- a/pkgs/by-name/di/displaycal/package.nix
+++ b/pkgs/by-name/di/displaycal/package.nix
@@ -16,13 +16,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "displaycal";
-  version = "3.10.1";
+  version = "3.10.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "displaycal";
     inherit (finalAttrs) version;
-    hash = "sha256-6Q/5ZUjssd6Qh9OxbCEhJQDGA1srQPAVM05047uE0KI=";
+    hash = "sha256-BiXTZ9VL2zdmXBf8HRKtanFjI04SuuvSUVjrFY8mgv8=";
   };
 
   nativeBuildInputs = [
