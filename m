From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-prebuilt: 1.1.3 -> 1.2.0
Date: Thu, 24 Dec 2026 09:39:57 +0000
Message-ID: <606831.patch.48c6859c3f4c@nixpkgs.nixlore.dev>
In-Reply-To: <606831@nixpkgs.nixlore.dev>
References: <606831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606831/commits/48c6859c3f4cd976949d037026deee4bac1d4547
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langgraph-prebuilt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-prebuilt/default.nix b/pkgs/development/python-modules/langgraph-prebuilt/default.nix
index 14665cc3c37b..149cbe5d57cf 100644
--- a/pkgs/development/python-modules/langgraph-prebuilt/default.nix
+++ b/pkgs/development/python-modules/langgraph-prebuilt/default.nix
@@ -32,14 +32,14 @@
 # It exists so the langgraph team can iterate on it without having to rebuild langgraph.
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-prebuilt";
-  version = "1.1.3";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "prebuilt==${finalAttrs.version}";
-    hash = "sha256-P/89kmOlNzpqthHPoRlsCSoQ/w45R9umeoqXsPipADU=";
+    hash = "sha256-pNGs9q1bD69FdArD5IayPE7rEP1MBub89QlzGFgR4Q8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/prebuilt";
