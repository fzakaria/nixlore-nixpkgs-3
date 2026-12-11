From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-dbbackup: 5.4.2 -> 5.4.5
Date: Fri, 11 Dec 2026 11:59:11 +0000
Message-ID: <600754.patch.c9f666a756ae@nixpkgs.nixlore.dev>
In-Reply-To: <600754@nixpkgs.nixlore.dev>
References: <600754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600754/commits/c9f666a756ae60f27f3b881863669e03075b1033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-dbbackup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
index 11a4482287ed..10f266c55289 100644
--- a/pkgs/development/python-modules/django-dbbackup/default.nix
+++ b/pkgs/development/python-modules/django-dbbackup/default.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-dbbackup";
-  version = "5.4.2";
+  version = "5.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Archmonger";
     repo = "django-dbbackup";
     tag = finalAttrs.version;
-    hash = "sha256-ew98eIJqM6a3Jrciq00WRa5AZG/8lP7gCRowzzlBcD0=";
+    hash = "sha256-RyNIBR0pFF4scewly6cgEojAoHJVo2WYQt9gXy6L1J4=";
   };
 
   build-system = [ hatchling ];
