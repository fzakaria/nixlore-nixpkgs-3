From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-structlog: 11.0.0 -> 12.0.1
Date: Fri, 01 Jan 2027 09:14:52 +0000
Message-ID: <610089.patch.d06bf4a131fa@nixpkgs.nixlore.dev>
In-Reply-To: <610089@nixpkgs.nixlore.dev>
References: <610089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610089/commits/d06bf4a131faaafe4d76b1e83696f2a0684ceaa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-structlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-structlog/default.nix b/pkgs/development/python-modules/django-structlog/default.nix
index 8b5cde32fc1d..3ab04780ed7f 100644
--- a/pkgs/development/python-modules/django-structlog/default.nix
+++ b/pkgs/development/python-modules/django-structlog/default.nix
@@ -25,14 +25,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-structlog";
-  version = "11.0.0";
+  version = "12.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jrobichaud";
     repo = "django-structlog";
     tag = finalAttrs.version;
-    hash = "sha256-8shICYmgl1u0dHNjK09QMxuwCJiS1zBKbcQtRB73gdw=";
+    hash = "sha256-4q3E1GTqh2e0j2x8QXxazjVRuYkQSY7Ud0H4h2UrI6E=";
   };
 
   build-system = [ setuptools ];
