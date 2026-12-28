From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tombi-toml.tombi: 1.12.0 -> 1.12.10
Date: Mon, 28 Dec 2026 13:06:31 +0000
Message-ID: <608470.patch.77c5cce4383d@nixpkgs.nixlore.dev>
In-Reply-To: <608470@nixpkgs.nixlore.dev>
References: <608470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608470/commits/77c5cce4383d0acf82ad107ba4dfb7ae177f7660
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/tombi-toml.tombi/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
index 406240dd13b3..119fe1b45b30 100644
--- a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
@@ -7,15 +7,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-W2vBSymyQPRId9XM9ze445TYK5nXebHo8RoaEynE9Lo=";
+      hash = "sha256-5gtDbK601/GYEFAC+V7mq/4nc5AqzVLIR8RvNoJExxo=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-KYyQlR352sjx/Z8O3Yu3JeDhVCuxMa0xjYkpcD7t1RY=";
+      hash = "sha256-XXCwYFzSt0aBSdUA+gNpPVdD1f/rNY0SNivabYTOYLM=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-cLCSHVkysAelTEjfcWqWVt0NUiCRPD+lZ/GTC+KQygg=";
+      hash = "sha256-kNUl7aOceoo/bxBz9xsoAYPYQaKUx7Ft9sJOZopG9LE=";
       arch = "darwin-arm64";
     };
   };
@@ -30,7 +30,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "tombi";
     publisher = "tombi-toml";
-    version = "1.12.0";
+    version = "1.12.10";
   };
   meta = {
     description = "TOML Language Server";
