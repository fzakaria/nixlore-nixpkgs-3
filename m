From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-secret-manager: 2.32.0 -> 2.34.0
Date: Sun, 06 Dec 2026 08:13:37 +0000
Message-ID: <598241.patch.57c542a58748@nixpkgs.nixlore.dev>
In-Reply-To: <598241@nixpkgs.nixlore.dev>
References: <598241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598241/commits/57c542a587487765aa9a136c7fe2b0504b0d5cbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-secret-manager/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-secret-manager/default.nix b/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
index 1605fc05ac1c..586d5c309bad 100644
--- a/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
+++ b/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-secret-manager";
-  version = "2.32.0";
+  version = "2.34.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_secret_manager";
     inherit version;
-    hash = "sha256-EEY19p8JT3F8rwtorfYj8PDPezI23LoS06UD6GNwF+g=";
+    hash = "sha256-yYS8SK58zbLSUpdGIjwSOYmW5jy+UQNB9WOJyYl+gSA=";
   };
 
   build-system = [ setuptools ];
