From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612151 -> 0.1.202612171
Date: Thu, 17 Dec 2026 07:31:53 +0000
Message-ID: <603549.patch.0f7bedd07acd@nixpkgs.nixlore.dev>
In-Reply-To: <603549@nixpkgs.nixlore.dev>
References: <603549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603549/commits/0f7bedd07acd89202e0a297561015cda2d0987f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612151...v0.1.202612171

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612171
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 7da4ff994316..98bac3f4605c 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612151";
+  version = "0.1.202612171";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9h0AYCEeWWa7hqE/1DiYOcPf87tHOFaNnUvVIo9a8vM=";
+    hash = "sha256-k5qcfpfCpQNmhxLef4k48+NrllraVlvsw6xBnOuLBDs=";
   };
 
   __darwinAllowLocalNetworking = true;
