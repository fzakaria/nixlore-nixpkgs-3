From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612121 -> 0.1.202612141
Date: Mon, 14 Dec 2026 09:16:51 +0000
Message-ID: <602245.patch.57a04ce191a2@nixpkgs.nixlore.dev>
In-Reply-To: <602245@nixpkgs.nixlore.dev>
References: <602245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602245/commits/57a04ce191a27710dedd37a9b110ba178306a76e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612121...v0.1.202612141

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612141
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 4dbf8b1be56a..8bf506a9f62f 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612121";
+  version = "0.1.202612141";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-69UewdRrp4jVtFAnKw3Qk9Y1I7I9zts1fcUdIRcGMtc=";
+    hash = "sha256-BDugDDD9ZyobrJpZy4lF9Mu2srfOrmimHjWyBTXsZbU=";
   };
 
   __darwinAllowLocalNetworking = true;
