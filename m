From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-phonenumber-field: 9.0.0 -> 9.1.0
Date: Sat, 26 Dec 2026 15:04:36 +0000
Message-ID: <607667.patch.1d83db9be13f@nixpkgs.nixlore.dev>
In-Reply-To: <607667@nixpkgs.nixlore.dev>
References: <607667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607667/commits/1d83db9be13fadf23039e4c03f1de6453b33a727
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-phonenumber-field/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
index 951a7dac7860..179901318d15 100644
--- a/pkgs/development/python-modules/django-phonenumber-field/default.nix
+++ b/pkgs/development/python-modules/django-phonenumber-field/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-phonenumber-field";
-  version = "9.0.0";
+  version = "9.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-phonenumber-field";
     repo = "django-phonenumber-field";
     tag = finalAttrs.version;
-    hash = "sha256-7ZDTTAzfMhsTHB714mv/wA6WpAFToUgGftz0yfvVclQ=";
+    hash = "sha256-1h4UJ2/LB+0DY1VKOLOOo4MZBBQJGvlMYsU1MUGSOJE=";
   };
 
   nativeBuildInputs = [ gettext ];
