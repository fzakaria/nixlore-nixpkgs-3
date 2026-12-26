From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] vscode-extensions.kilocode.kilo-code: 7.8.40 -> 7.11.2
Date: Sat, 26 Dec 2026 20:31:53 +0000
Message-ID: <607759.patch.d1973892acc6@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/d1973892acc6a2ab1672f9b6d677c09cab46b0e7
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/kilocode.kilo-code/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix b/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
index fbdcb4238e87..256e4af1d070 100644
--- a/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-bcH9fAvXzH6sNdAN8FUzp2VLueijOPhr4w1ugG6QcyU=";
+          hash = "sha256-6+oMtPfLcCfUIZ8/xaYQn5LzcS4rxzNyDMvUyHKz3VQ=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-OLaxXPLGUHcqJaaXjb4pjW26LgVNpKlzpJ593ZIga2I=";
+          hash = "sha256-ogbJnNMRcL3FqKChKTGo0BScQF+nSAhfwGply30PeAc=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-MNJ/DthQSMsSD1s/LZWdxTxYJq8uiA3G5sRgEiBD8A0=";
+          hash = "sha256-K39paYzGVuodwLTu+WoptbZj8ZB9s41o2QfdJSHvSxs=";
         };
       };
     in
     {
       publisher = "kilocode";
       name = "Kilo-Code";
-      version = "7.8.40";
+      version = "7.11.2";
     }
     // sources.${stdenv.hostPlatform.system}
       or (throw "Unsupported system ${stdenv.hostPlatform.system}");
