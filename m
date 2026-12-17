From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ldaptor: 21.2.0 -> 26.0.0
Date: Thu, 17 Dec 2026 14:33:44 +0000
Message-ID: <603792.patch.2b787017e088@nixpkgs.nixlore.dev>
In-Reply-To: <603792@nixpkgs.nixlore.dev>
References: <603792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603792/commits/2b787017e0886a8a1079c55ad2c1fb0323db2422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217143344.NYUMpDSztPGGXdg8tmWdZw_v6uf7atKRnEJChRxCE84@z>

---
 pkgs/development/python-modules/ldaptor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ldaptor/default.nix b/pkgs/development/python-modules/ldaptor/default.nix
index 620453c47603..a4ce76a3139d 100644
--- a/pkgs/development/python-modules/ldaptor/default.nix
+++ b/pkgs/development/python-modules/ldaptor/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "ldaptor";
-  version = "21.2.0";
+  version = "26.0.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jEnrGTddSqs+W4NYYGFODLF+VrtaIOGHSAj6W+xno1g=";
+    hash = "sha256-jNV1tGjYe3dbHGxrDX+axLeUEHrIP/wEZn0DqSvr47w=";
   };
 
   propagatedBuildInputs = [
