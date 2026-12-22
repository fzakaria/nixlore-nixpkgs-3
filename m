From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] python3Packages.langchain-protocol: 0.0.21 -> 0.0.22
Date: Tue, 22 Dec 2026 23:11:19 +0000
Message-ID: <606194.patch.bfd4c2b003ce@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/bfd4c2b003cedf4b7bd18e4929a1161ba0f6fc14
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231119.v0SJJxYVrt70R-f7t4DQjBoRPwFTJhNDzy0ejI5btJ8@z>

---
 .../development/python-modules/langchain-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-protocol/default.nix b/pkgs/development/python-modules/langchain-protocol/default.nix
index e8f3e5ccf521..4ff3677ed6ed 100644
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
