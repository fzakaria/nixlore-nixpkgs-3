From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.12.13 -> 2026.12.15
Date: Wed, 16 Dec 2026 06:35:42 +0000
Message-ID: <603081.patch.1628790af24d@nixpkgs.nixlore.dev>
In-Reply-To: <603081@nixpkgs.nixlore.dev>
References: <603081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603081/commits/1628790af24dcb5dca2a2344935158b44c215562
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 353a84e63100..5806ecd7593c 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.13";
+  version = "2026.12.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-zmtzCfmvJ01deyvSYuNPS9Nj39CmcHf+4+8wi4dVo4k=";
+    hash = "sha256-5EE6JtoBejGtpxCSoaM2RAPJo6XnwQX5gwCQuaSKxvU=";
   };
 
   build-system = [ hatchling ];
