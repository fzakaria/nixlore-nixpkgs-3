From: "scalavisison" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] truvari: fixed pr requirements
Date: Wed, 09 Oct 2019 19:08:50 +0000
Message-ID: <70877.patch.b0110585a853@nixpkgs.nixlore.dev>
In-Reply-To: <70877@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877/commits/b0110585a853c997af9760bdfa21075ea6636e93
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/truvari/default.nix | 1 -
 pkgs/development/python-modules/pyvcf/default.nix     | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
index 28d776e7dd0d..9bd5d137cb5e 100644
--- a/pkgs/applications/science/biology/truvari/default.nix
+++ b/pkgs/applications/science/biology/truvari/default.nix
@@ -9,7 +9,6 @@
 , pyfaidx
 , intervaltree
 }:
-
 pythonPackages.buildPythonPackage rec {
 
   pname = "truvari";
diff --git a/pkgs/development/python-modules/pyvcf/default.nix b/pkgs/development/python-modules/pyvcf/default.nix
index 71e972b40d81..6b68e6790c30 100644
--- a/pkgs/development/python-modules/pyvcf/default.nix
+++ b/pkgs/development/python-modules/pyvcf/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , pytest
 }:
-
 buildPythonPackage rec {
 
   pname = "PyVCF";
