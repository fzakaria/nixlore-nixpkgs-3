From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-allauth: 65.22.1 -> 65.23.3
Date: Fri, 25 Dec 2026 19:05:33 +0000
Message-ID: <607339.patch.7babad09aced@nixpkgs.nixlore.dev>
In-Reply-To: <607339@nixpkgs.nixlore.dev>
References: <607339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607339/commits/7babad09acedadaaef5a62d41253163127c0c549
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-allauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 628b70f74d66..f0babb93bdbe 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "65.22.1";
+  version = "65.23.3";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "allauth";
     repo = "django-allauth";
     tag = version;
-    hash = "sha256-nr7eryORqf5/ILW9blmI3BcGgpUuGiG4yPlS5TI3mY8=";
+    hash = "sha256-Sq/PXgEI5iohroRXIOY+gKpyEXoytKuiTEMzLGjA+iQ=";
   };
 
   nativeBuildInputs = [ gettext ];
