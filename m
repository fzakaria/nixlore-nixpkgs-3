From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-i18nfield: 1.12.0 -> 1.12.1
Date: Sun, 27 Dec 2026 10:14:37 +0000
Message-ID: <607979.patch.4f3e11948a9c@nixpkgs.nixlore.dev>
In-Reply-To: <607979@nixpkgs.nixlore.dev>
References: <607979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607979/commits/4f3e11948a9c73064dec85e46fc46de992acb6e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-i18nfield/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-i18nfield/default.nix b/pkgs/development/python-modules/django-i18nfield/default.nix
index a1177514fc4b..6dadd4d91044 100644
--- a/pkgs/development/python-modules/django-i18nfield/default.nix
+++ b/pkgs/development/python-modules/django-i18nfield/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "django-i18nfield";
-  version = "1.12.0";
+  version = "1.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "django-i18nfield";
     tag = version;
-    hash = "sha256-3+nWr4UENvjzFH3E0CNl/s6uOe9ZYM4/bWcVqU0megc=";
+    hash = "sha256-3gqZBbusXsMDOtoOW36ROkemXeOCJPWST+IT1yhJ2/Q=";
   };
 
   build-system = [ setuptools ];
