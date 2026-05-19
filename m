From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redshift-connector: 2.1.13 -> 2.2.1
Date: Tue, 19 May 2026 03:52:35 +0000
Message-ID: <521804.patch.527bae70b340@nixpkgs.nixlore.dev>
In-Reply-To: <521804@nixpkgs.nixlore.dev>
References: <521804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521804/commits/527bae70b3408ffab06384e23fbef05cd6f8a032
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/redshift-connector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
index 150310de4870..634000dbeea6 100644
--- a/pkgs/development/python-modules/redshift-connector/default.nix
+++ b/pkgs/development/python-modules/redshift-connector/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "redshift-connector";
-  version = "2.1.13";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-redshift-python-driver";
     tag = "v${version}";
-    hash = "sha256-sjHLw3qpEWaqaGrsaS903NbuAPscnr+GlV4znQD+Hu4=";
+    hash = "sha256-z9xSzKCqLenK6NzvboKyf5krsMqEhJwSSGqZ4ThgJtQ=";
   };
 
   # remove addops as they add test directory and coverage parameters to pytest
