From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-dataproc: 5.31.0 -> 5.35.0
Date: Fri, 23 Oct 2026 01:40:24 +0000
Message-ID: <577615.patch.dc87b1f7b2f3@nixpkgs.nixlore.dev>
In-Reply-To: <577615@nixpkgs.nixlore.dev>
References: <577615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577615/commits/dc87b1f7b2f3b3d6dd3a6d7ebb1819c572c28201
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-dataproc/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-dataproc/default.nix b/pkgs/development/python-modules/google-cloud-dataproc/default.nix
index cb250d805fb6..ba7202323d48 100644
--- a/pkgs/development/python-modules/google-cloud-dataproc/default.nix
+++ b/pkgs/development/python-modules/google-cloud-dataproc/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-dataproc";
-  version = "5.31.0";
+  version = "5.35.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_dataproc";
     inherit version;
-    hash = "sha256-Vu3IMbQZCrtLPDuVGukO1RHh31lvCzqWQ15ceolLCRw=";
+    hash = "sha256-6z7YXmL7KX4kSEzf4p72mpox6ZTWkJBPz7ZdS5Uqayw=";
   };
 
   build-system = [ setuptools ];
