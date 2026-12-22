From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-choices-field: 4.0.0 -> 5.0.0
Date: Tue, 22 Dec 2026 21:45:36 +0000
Message-ID: <606163.patch.50b08cc5cc9f@nixpkgs.nixlore.dev>
In-Reply-To: <606163@nixpkgs.nixlore.dev>
References: <606163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606163/commits/50b08cc5cc9f1273edd02ed6cfac9a34695e6adb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-choices-field/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-choices-field/default.nix b/pkgs/development/python-modules/django-choices-field/default.nix
index e568e989ec65..c7a82ef0357a 100644
--- a/pkgs/development/python-modules/django-choices-field/default.nix
+++ b/pkgs/development/python-modules/django-choices-field/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "django-choices-field";
-  version = "4.0.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bellini666";
     repo = "django-choices-field";
     tag = "v${version}";
-    hash = "sha256-EnJMn6tAjhylY8qsT/T/N9v/w/vD+d93U2RMxwEcc84=";
+    hash = "sha256-48U5N0tSq/I4Qbajlnd2kDzxfQz5o1wLf0l2DakFxFU=";
   };
 
   build-system = [ poetry-core ];
