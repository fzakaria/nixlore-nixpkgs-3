From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.django-mptt: 0.21.1 -> 0.25
Date: Mon, 21 Dec 2026 21:33:40 +0000
Message-ID: <605723.patch.86be59f36630@nixpkgs.nixlore.dev>
In-Reply-To: <605723@nixpkgs.nixlore.dev>
References: <605723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605723/commits/86be59f36630043412850c03d6f5206b19cf436b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221213340.Mr9oMP-ptgrVlph5a1yJlJw1QC4549ln3aaOiYY1e2s@z>

https://github.com/django-mptt/django-mptt/compare/0.21.1...0.25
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
