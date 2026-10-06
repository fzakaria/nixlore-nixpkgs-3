From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-js-asset: 4.2 -> 6.0a2
Date: Tue, 06 Oct 2026 00:08:02 +0000
Message-ID: <570676.patch.42d9151ef1f7@nixpkgs.nixlore.dev>
In-Reply-To: <570676@nixpkgs.nixlore.dev>
References: <570676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570676/commits/42d9151ef1f749e414a3616602be6e28e10f8c1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-js-asset/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-js-asset/default.nix b/pkgs/development/python-modules/django-js-asset/default.nix
index 12c6499b033f..7e85af803669 100644
--- a/pkgs/development/python-modules/django-js-asset/default.nix
+++ b/pkgs/development/python-modules/django-js-asset/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "django-js-asset";
-  version = "4.2";
+  version = "6.0a2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "feincms";
     repo = "django-js-asset";
     tag = version;
-    hash = "sha256-DGaVoscW76sLqP7E1goKgzphIk1tyqeW3B5ZCoCyGtM=";
+    hash = "sha256-qaE+ijL053AOS84YFWhohoIEa2muMdWPoNhBHEiUIZ8=";
   };
 
   build-system = [ hatchling ];
