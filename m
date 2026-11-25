From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mptt: 0.21.1 -> 0.25
Date: Wed, 25 Nov 2026 11:57:52 +0000
Message-ID: <593016.patch.05a1f60957fd@nixpkgs.nixlore.dev>
In-Reply-To: <593016@nixpkgs.nixlore.dev>
References: <593016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593016/commits/05a1f60957fd7d47641c37d74191c00d59ebb196
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mptt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-mptt/default.nix b/pkgs/development/python-modules/django-mptt/default.nix
index b4029300b3f9..c4343c8347ad 100644
--- a/pkgs/development/python-modules/django-mptt/default.nix
+++ b/pkgs/development/python-modules/django-mptt/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "django-mptt";
-  version = "0.21.1";
+  version = "0.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-mptt";
     repo = "django-mptt";
     rev = version;
-    hash = "sha256-E5iItZ4LZA44Rft9TBNWuOCAUb2YHRyIb7D8FgoiMKQ=";
+    hash = "sha256-mH0ybLr8CL+IL+QHYVn0tEdEkTHQw8D5GVcWtpZ1Mwg=";
   };
 
   build-system = [ hatchling ];
