From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] vscode-extensions.tombi-toml.tombi: 1.11.4 -> 1.12.0
Date: Sat, 21 Nov 2026 12:31:56 +0000
Message-ID: <591265.patch.0f5b31505e5a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0f5b31505e5ac9ef38439e714262721841f33ef9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/tombi-toml.tombi/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
index 45fb49bdb777..406240dd13b3 100644
--- a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
@@ -7,15 +7,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-Og7X6sGSdK4yofZScKVaSu5ZOMxLjiyteZRTaLrNQyQ=";
+      hash = "sha256-W2vBSymyQPRId9XM9ze445TYK5nXebHo8RoaEynE9Lo=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-G8QsXe0ikbnLO1qGsYeHyKHnpio8rTfrVPwPLytakJY=";
+      hash = "sha256-KYyQlR352sjx/Z8O3Yu3JeDhVCuxMa0xjYkpcD7t1RY=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-WSqq71dddh7VggTPUCkJF1z5GfzUvLCN4fNTYtGNDE4=";
+      hash = "sha256-cLCSHVkysAelTEjfcWqWVt0NUiCRPD+lZ/GTC+KQygg=";
       arch = "darwin-arm64";
     };
   };
@@ -30,7 +30,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "tombi";
     publisher = "tombi-toml";
-    version = "1.11.4";
+    version = "1.12.0";
   };
   meta = {
     description = "TOML Language Server";
