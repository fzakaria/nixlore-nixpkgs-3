From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.insightface: 1.0.1 -> 2.2
Date: Fri, 18 Sep 2026 00:35:51 +0000
Message-ID: <564388.patch.a8df03cc25df@nixpkgs.nixlore.dev>
In-Reply-To: <564388@nixpkgs.nixlore.dev>
References: <564388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564388/commits/a8df03cc25df31eca0bf21ad448684c28f8f97cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/insightface/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
index 2fd0961b4d91..3054da4437be 100644
--- a/pkgs/development/python-modules/insightface/default.nix
+++ b/pkgs/development/python-modules/insightface/default.nix
@@ -35,13 +35,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "insightface";
-  version = "1.0.1";
+  version = "2.2";
   pyproject = true;
 
   # No tags on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-J68kiRu7pHDLNXOzZqD8yomJ/IUDyfjygejLpv1xYHU=";
+    hash = "sha256-BfL5uZ9SUmoawv2g/klUVtVEqItvKZ41S3o1ivIKKPU=";
   };
 
   build-system = [
