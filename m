From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-checkpoint-postgres: 3.3.0 -> 3.3.1
Date: Fri, 01 Jan 2027 22:38:49 +0000
Message-ID: <610332.patch.55933bc80e8a@nixpkgs.nixlore.dev>
In-Reply-To: <610332@nixpkgs.nixlore.dev>
References: <610332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610332/commits/55933bc80e8add7206d66d3712cada910735cb63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-checkpoint-postgres/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
index 697c4e69e5e6..cdd148403c26 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-checkpoint-postgres";
-  version = "3.3.0";
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "checkpointpostgres==${finalAttrs.version}";
-    hash = "sha256-A0bQ0ob43Ji1sgs4UdWHOQIriOCh/f6igmQtWZWgwTU=";
+    hash = "sha256-Fx6AV4xv8nOFY9yZ1MpIbiBIZVwrQfwpc4YUUa9Z5K0=";
   };
 
   postgresqlTestSetupPost = ''
