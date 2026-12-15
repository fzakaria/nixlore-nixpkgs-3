From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612141 -> 0.1.202612151
Date: Tue, 15 Dec 2026 09:54:46 +0000
Message-ID: <602708.patch.05d75392dbe9@nixpkgs.nixlore.dev>
In-Reply-To: <602708@nixpkgs.nixlore.dev>
References: <602708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602708/commits/05d75392dbe987b0bef9f1f4247e5a905299a62d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612141...v0.1.202612151

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612151
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 8bf506a9f62f..7da4ff994316 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612141";
+  version = "0.1.202612151";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BDugDDD9ZyobrJpZy4lF9Mu2srfOrmimHjWyBTXsZbU=";
+    hash = "sha256-9h0AYCEeWWa7hqE/1DiYOcPf87tHOFaNnUvVIo9a8vM=";
   };
 
   __darwinAllowLocalNetworking = true;
