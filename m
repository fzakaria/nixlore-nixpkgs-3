From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.django-js-asset: 4.2 -> 5.0
Date: Mon, 21 Dec 2026 21:33:43 +0000
Message-ID: <605723.patch.2a7240612250@nixpkgs.nixlore.dev>
In-Reply-To: <605723@nixpkgs.nixlore.dev>
References: <605723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605723/commits/2a724061225083b8365c2102f8951c860d123527
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221213343.hrwApTA6yxVurEWtq9KkmXuXq0S4j6iI7p5WfqRwhq4@z>

https://github.com/feincms/django-js-asset/blob/5.0/CHANGELOG.rst
---
 pkgs/development/python-modules/django-js-asset/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-js-asset/default.nix b/pkgs/development/python-modules/django-js-asset/default.nix
index 12c6499b033f..ddb16d332036 100644
--- a/pkgs/development/python-modules/django-js-asset/default.nix
+++ b/pkgs/development/python-modules/django-js-asset/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "django-js-asset";
-  version = "4.2";
+  version = "5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "feincms";
     repo = "django-js-asset";
     tag = version;
-    hash = "sha256-DGaVoscW76sLqP7E1goKgzphIk1tyqeW3B5ZCoCyGtM=";
+    hash = "sha256-nKl/G3gCNNH4njDTb6jR5gGKDvDVV/rpDY40JcLtSuU=";
   };
 
   build-system = [ hatchling ];
