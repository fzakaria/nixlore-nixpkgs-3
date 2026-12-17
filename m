From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-json-languageserver: 1.149.0 -> 1.151.0
Date: Thu, 17 Dec 2026 00:33:59 +0000
Message-ID: <603464.patch.6f546b194625@nixpkgs.nixlore.dev>
In-Reply-To: <603464@nixpkgs.nixlore.dev>
References: <603464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603464/commits/6f546b194625350c2cdc023f33bea33560bbe9f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-json-languageserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
index b14f859ac268..646099000f67 100644
--- a/pkgs/by-name/vs/vscode-json-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vscode-json-languageserver";
-  version = "1.149.0";
+  version = "1.151.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-tike1fwusHJ6NMpcrMZwekfKCDeZqiIUW5HMoZYffGM=";
+    hash = "sha256-qoab07xOqJYPA8OUUTD8/nuc67XXk2rbUr5X48epXbE=";
   };
 
   # pnpm installs the workspace root's dependencies even with `--filter`
