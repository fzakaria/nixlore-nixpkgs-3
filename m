From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.django-i18nfield: 1.12.0 -> 1.12.1
Date: Mon, 21 Dec 2026 21:33:38 +0000
Message-ID: <605723.patch.37886b1583af@nixpkgs.nixlore.dev>
In-Reply-To: <605723@nixpkgs.nixlore.dev>
References: <605723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605723/commits/37886b1583aff6d5eb4481f7d6e54a8bece4e04a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221213338.e9-0rbRAW3HZrDtA8ArXHKrzCLkHfAyKHOtuPAcOheA@z>

https://github.com/raphaelm/django-i18nfield/compare/1.12.0...1.12.1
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
