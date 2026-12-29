From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httpxthrottlecache: 0.7.0 -> 0.7.1
Date: Tue, 29 Dec 2026 04:13:53 +0000
Message-ID: <608797.patch.ead0f121bee0@nixpkgs.nixlore.dev>
In-Reply-To: <608797@nixpkgs.nixlore.dev>
References: <608797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608797/commits/ead0f121bee0dc30f7536b55225fc9f83371f6d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/httpxthrottlecache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpxthrottlecache/default.nix b/pkgs/development/python-modules/httpxthrottlecache/default.nix
index bd00b88f9185..1a0a6a25f944 100644
--- a/pkgs/development/python-modules/httpxthrottlecache/default.nix
+++ b/pkgs/development/python-modules/httpxthrottlecache/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "httpxthrottlecache";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paultiq";
     repo = "httpxthrottlecache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UTio/RU/r8pAhtogIKvOunC554BHmQ6UfhQ0OaELmqM=";
+    hash = "sha256-pt90x+myY2OTTr2z2niPdRbVQb/vC5gz+7321iU5yro=";
   };
 
   build-system = [
