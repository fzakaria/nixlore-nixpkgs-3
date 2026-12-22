From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] python3Packages.langchain: 1.5.2 -> 1.7.1
Date: Tue, 22 Dec 2026 23:11:27 +0000
Message-ID: <606194.patch.578b1fe16ee8@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/578b1fe16ee87f032e3685768c319eb574048c37
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231127.h89jPAp7Rt9PYLDhDjnEJNQx_lXk259Je_z5Ub8PhFU@z>

---
 pkgs/development/python-modules/langchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 7a7180c2dc69..6df267c086da 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain";
-  version = "1.5.2";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${finalAttrs.version}";
-    hash = "sha256-vKod7yWBB3Z/8urzsUJcHp4SA+n04e4CagufIql8qMw=";
+    hash = "sha256-Jwi19dG+k0fDTqfUjXVY62bIaJ/FhFiZnAnYyVTS12Y=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/langchain_v1";
