From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-garmin: 0.2.2 -> 0.3.0
Date: Sun, 27 Dec 2026 11:19:44 +0000
Message-ID: <608008.patch.ef9a6cc58109@nixpkgs.nixlore.dev>
In-Reply-To: <608008@nixpkgs.nixlore.dev>
References: <608008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608008/commits/ef9a6cc58109d0b4a935660418a5f46c1222ec2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-garmin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-garmin/default.nix b/pkgs/development/python-modules/ha-garmin/default.nix
index 8a043fa4f98a..de2e06b9cddd 100644
--- a/pkgs/development/python-modules/ha-garmin/default.nix
+++ b/pkgs/development/python-modules/ha-garmin/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-garmin";
-  version = "0.2.2";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "ha-garmin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IDb7bmXcMzTDKFoGjt1eFTeOjHoIRmhNOa7tewhEZXo=";
+    hash = "sha256-nvJjtrX/S74YGSW1CTb4V3Kuie2bMLp1MnXHRIEan70=";
   };
 
   build-system = [ setuptools ];
