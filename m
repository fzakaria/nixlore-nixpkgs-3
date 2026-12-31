From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-mcp: 3.3.0 -> 3.5.1
Date: Thu, 31 Dec 2026 16:33:47 +0000
Message-ID: <609893.patch.927d360abd5f@nixpkgs.nixlore.dev>
In-Reply-To: <609893@nixpkgs.nixlore.dev>
References: <609893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609893/commits/927d360abd5fea043f0906e842a5e9e6ed489f58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231163347.9FoyBGmQ2HLmixSgQldeXA8-MEzEzve39ilcv6BQd4Q@z>

---
 pkgs/development/python-modules/docling-mcp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-mcp/default.nix b/pkgs/development/python-modules/docling-mcp/default.nix
index c86ad875cada..f2fac39e084e 100644
--- a/pkgs/development/python-modules/docling-mcp/default.nix
+++ b/pkgs/development/python-modules/docling-mcp/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-mcp";
-  version = "3.3.0";
+  version = "3.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3xSk9EvRPS508bOpxiyLNAsysp7+58AIFiMB64fzkqA=";
+    hash = "sha256-J88aUOvnHPVzoZctiuQR8zq/xwWrYefXrXL2vkRCNJQ=";
   };
 
   pythonRemoveDeps = [
