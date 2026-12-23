From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-pyasn1: 0.6.0.20261113 -> 0.6.0.20261220
Date: Wed, 23 Dec 2026 04:49:58 +0000
Message-ID: <606272.patch.14e9cc15da64@nixpkgs.nixlore.dev>
In-Reply-To: <606272@nixpkgs.nixlore.dev>
References: <606272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606272/commits/14e9cc15da64555363cf8032ac960cb99c80a8a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pyasn1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-pyasn1/default.nix b/pkgs/development/python-modules/types-pyasn1/default.nix
index c88121d9dcda..e03fe5442f57 100644
--- a/pkgs/development/python-modules/types-pyasn1/default.nix
+++ b/pkgs/development/python-modules/types-pyasn1/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-pyasn1";
-  version = "0.6.0.20261113";
+  version = "0.6.0.20261220";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_pyasn1";
     inherit (finalAttrs) version;
-    hash = "sha256-1tSAupV9Jw7W2Pk9h1KUu5lu0HPWmuw3mIKX5LUFfWM=";
+    hash = "sha256-ECsADnTsUSbr5dJVHQyIwnT//8YkZm6MvmdUYEpbiwk=";
   };
 
   build-system = [ setuptools ];
