From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grandstream-home-api: 0.1.9 -> 0.1.10
Date: Mon, 21 Dec 2026 01:31:56 +0000
Message-ID: <605301.patch.9f6bd2ff582e@nixpkgs.nixlore.dev>
In-Reply-To: <605301@nixpkgs.nixlore.dev>
References: <605301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605301/commits/9f6bd2ff582eff740f3fe7575e8576a770b254fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grandstream-home-api/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grandstream-home-api/default.nix b/pkgs/development/python-modules/grandstream-home-api/default.nix
index 9dee435d4ec3..b49a77534517 100644
--- a/pkgs/development/python-modules/grandstream-home-api/default.nix
+++ b/pkgs/development/python-modules/grandstream-home-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "grandstream-home-api";
-  version = "0.1.9";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtxu-gs";
     repo = "grandstream_home_api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sZLBQlsUyeej+t6avtDdITc5qVCcICMV7CG5ITdNP88=";
+    hash = "sha256-owPg1YeebDwYtWorXm6HTUdO6FLsr/ea9o1uIKYT5mw=";
   };
 
   build-system = [ hatchling ];
