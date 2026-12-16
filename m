From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomusiccast: 0.15.0 -> 0.16.0
Date: Wed, 16 Dec 2026 00:02:55 +0000
Message-ID: <603004.patch.16f31e6d3c48@nixpkgs.nixlore.dev>
In-Reply-To: <603004@nixpkgs.nixlore.dev>
References: <603004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603004/commits/16f31e6d3c4813194d7a29ad2b35a7fb6af9596f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomusiccast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomusiccast/default.nix b/pkgs/development/python-modules/aiomusiccast/default.nix
index 9aba589e9abe..e2ba3ab8a428 100644
--- a/pkgs/development/python-modules/aiomusiccast/default.nix
+++ b/pkgs/development/python-modules/aiomusiccast/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiomusiccast";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vigonotion";
     repo = "aiomusiccast";
     tag = version;
-    hash = "sha256-oFA8i/cdDqOQ9Fq0VWd8eiOg8F1+MNxWanNqoao5+pM=";
+    hash = "sha256-ex6aYtw0+hribuAymS+GDBrwgeSH6UuH2K3Ll9WnG2s=";
   };
 
   postPatch = ''
