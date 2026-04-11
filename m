From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulumi-aws: 7.43.0 -> 7.58.0
Date: Sat, 11 Apr 2026 05:42:52 +0000
Message-ID: <508848.patch.8bafed0b5cf8@nixpkgs.nixlore.dev>
In-Reply-To: <508848@nixpkgs.nixlore.dev>
References: <508848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508848/commits/8bafed0b5cf8d969cb65170cb5377d0af9e55e84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulumi-aws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
index de9304bc699c..0226133ee693 100644
--- a/pkgs/development/python-modules/pulumi-aws/default.nix
+++ b/pkgs/development/python-modules/pulumi-aws/default.nix
@@ -11,14 +11,14 @@
 buildPythonPackage rec {
   pname = "pulumi-aws";
   # Version is independent of pulumi's.
-  version = "7.43.0";
+  version = "7.58.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-aws";
     tag = "v${version}";
-    hash = "sha256-TAwRlBMtP/HnasaEb4Pl4LAzhwugbo/jKcZ4Z+cadJM=";
+    hash = "sha256-ZDvBSCUU1JjfVm/s1po1B2QOzukS+cTv2MEgKgrHuPs=";
   };
 
   sourceRoot = "${src.name}/sdk/python";
