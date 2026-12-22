From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python3Packages.langgraph-checkpoint-postgres: 3.2.1 -> 3.3.0
Date: Tue, 22 Dec 2026 23:11:25 +0000
Message-ID: <606194.patch.d1a317f54d3b@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/d1a317f54d3b9c9f170133ad0dd80618204062d2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231125.YMf1EFuZU_2i2h8u2vRB4CINpWVcihOV_KjsEJt_ZSM@z>

---
 .../python-modules/langgraph-checkpoint-postgres/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
index 8c00d6d167c2..697c4e69e5e6 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-checkpoint-postgres";
-  version = "3.2.1";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "checkpointpostgres==${finalAttrs.version}";
-    hash = "sha256-+uJMkun2WH7ImxnrgfD5mRG1iY3VcJAE4D5WiLHgLcE=";
+    hash = "sha256-A0bQ0ob43Ji1sgs4UdWHOQIriOCh/f6igmQtWZWgwTU=";
   };
 
   postgresqlTestSetupPost = ''
