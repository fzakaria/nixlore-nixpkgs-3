From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-reversion: 6.5.2 -> 6.6.0
Date: Sat, 02 Jan 2027 05:33:56 +0000
Message-ID: <610442.patch.3c24f6eff7a4@nixpkgs.nixlore.dev>
In-Reply-To: <610442@nixpkgs.nixlore.dev>
References: <610442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610442/commits/3c24f6eff7a4efd92e3ef4ede534d7798bb5c14f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-reversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-reversion/default.nix b/pkgs/development/python-modules/django-reversion/default.nix
index 29ddf2fdf2e4..1ee76411725f 100644
--- a/pkgs/development/python-modules/django-reversion/default.nix
+++ b/pkgs/development/python-modules/django-reversion/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "django-reversion";
-  version = "6.5.2";
+  version = "6.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "django_reversion";
     inherit version;
-    hash = "sha256-EA+nIum/nLaIZbZ4+Q5UFRZsN5jYOeEPj87WNr9jwJ0=";
+    hash = "sha256-uPQlIZz6RUKPlZs6kxMl1CkZ9jjaTwBdEf3ljNz4AlY=";
   };
 
   build-system = [ setuptools ];
