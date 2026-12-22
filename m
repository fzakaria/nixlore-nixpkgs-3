From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] python3Packages.langchain-protocol: 0.0.21 -> 0.0.22
Date: Tue, 22 Dec 2026 23:11:19 +0000
Message-ID: <606194.patch.61508faf21c9@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/61508faf21c9ac5fdd68f15fad29ca1feb61113c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-protocol/default.nix b/pkgs/development/python-modules/langchain-protocol/default.nix
index 7ffd634843e3..a76863bf1123 100644
--- a/pkgs/development/python-modules/langchain-protocol/default.nix
+++ b/pkgs/development/python-modules/langchain-protocol/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-protocol";
-  version = "0.0.21";
+  version = "0.0.22";
   pyproject = true;
 
   # Not available vis Github yet; required by langchain-core
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "agent-protocol";
     tag = "langchain-protocol==${finalAttrs.version}";
-    hash = "sha256-r+pD5szWXzcVVIEHo9cA4IHFXU6yEVcbBdBO2NFDQjQ=";
+    hash = "sha256-cBo+wAElPcHOnMx3VOy/GSeXStiESya1Cd73+mUWka8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/streaming/py";
