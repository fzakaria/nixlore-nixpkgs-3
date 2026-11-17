From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-compute: 1.57.0 -> 1.59.0
Date: Tue, 17 Nov 2026 11:47:21 +0000
Message-ID: <589481.patch.4434da583c7a@nixpkgs.nixlore.dev>
In-Reply-To: <589481@nixpkgs.nixlore.dev>
References: <589481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589481/commits/4434da583c7a82df0fdd930ee3a4c27ceaafe2a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-compute/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-compute/default.nix b/pkgs/development/python-modules/google-cloud-compute/default.nix
index 4f4be35de808..231d1aa4a76f 100644
--- a/pkgs/development/python-modules/google-cloud-compute/default.nix
+++ b/pkgs/development/python-modules/google-cloud-compute/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-compute";
-  version = "1.57.0";
+  version = "1.59.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_compute";
     inherit version;
-    hash = "sha256-dy0UV2Us9YJFg9eZapuIX9X1cmOUxVSQypnC63ig4Jw=";
+    hash = "sha256-wQQGDQntQuQ9fmqJMU1DPi16yGMoAyQze3NiGB6VmnU=";
   };
 
   build-system = [ setuptools ];
