From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boto3-stubs: 1.45.6 -> 1.45.7
Date: Wed, 23 Dec 2026 07:27:35 +0000
Message-ID: <606305.patch.5ff3e023b671@nixpkgs.nixlore.dev>
In-Reply-To: <606305@nixpkgs.nixlore.dev>
References: <606305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606305/commits/5ff3e023b671ff03b9d08c251b2f94a50eb82519
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index dae49373fb14..84d439d11be4 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.45.6";
+  version = "1.45.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-7h9jHQPT0Acq45XLQckTxdT1WnVKVELiKCjrXc+XXUA=";
+    hash = "sha256-9q+zcxFQpvkZbVA/sKjdAOrGwn3+741SJp5l7lNSY6A=";
   };
 
   build-system = [ setuptools ];
