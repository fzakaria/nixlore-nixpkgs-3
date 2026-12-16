From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.12.24 -> 2026.12.27
Date: Wed, 16 Dec 2026 06:35:42 +0000
Message-ID: <603081.patch.01f70a06f27c@nixpkgs.nixlore.dev>
In-Reply-To: <603081@nixpkgs.nixlore.dev>
References: <603081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603081/commits/01f70a06f27ce0159fffde451bad5301deef8d93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index ee2f0de66846..73d3b204fe44 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.24";
+  version = "2026.12.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-j+W93xI3bMZmoMm7c2RGDRn/NcW70L63vCLURmEt2uE=";
+    hash = "sha256-Q+WLYn6JY7iGRudipv8WN8G6H5ftXHCUJosBo17bN5Q=";
   };
 
   build-system = [ hatchling ];
