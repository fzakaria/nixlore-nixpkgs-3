From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-json-languageserver: 1.151.0 -> 1.151.1
Date: Tue, 29 Dec 2026 05:54:45 +0000
Message-ID: <608818.patch.902c2c2e6625@nixpkgs.nixlore.dev>
In-Reply-To: <608818@nixpkgs.nixlore.dev>
References: <608818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608818/commits/902c2c2e662558bb37e18515095847455bbe9b86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-json-languageserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
index 646099000f67..21e441e2130c 100644
--- a/pkgs/by-name/vs/vscode-json-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vscode-json-languageserver";
-  version = "1.151.0";
+  version = "1.151.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-qoab07xOqJYPA8OUUTD8/nuc67XXk2rbUr5X48epXbE=";
+    hash = "sha256-dZ2EQqYCRFInpN/PFLYSmT/YiWDlRf1DyKDvpWCQXBQ=";
   };
 
   # pnpm installs the workspace root's dependencies even with `--filter`
