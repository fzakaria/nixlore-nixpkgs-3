From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.pkief.material-icon-theme: 5.40.0 -> 5.41.0
Date: Mon, 14 Dec 2026 07:11:39 +0000
Message-ID: <602226.patch.4aee0f4fbd94@nixpkgs.nixlore.dev>
In-Reply-To: <602226@nixpkgs.nixlore.dev>
References: <602226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602226/commits/4aee0f4fbd94f6c4df36b87a1466b6482bf227c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/pkief.material-icon-theme/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/pkief.material-icon-theme/default.nix b/pkgs/applications/editors/vscode/extensions/pkief.material-icon-theme/default.nix
index f2765f1f7728..969bd6b2170a 100644
--- a/pkgs/applications/editors/vscode/extensions/pkief.material-icon-theme/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/pkief.material-icon-theme/default.nix
@@ -6,8 +6,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "material-icon-theme";
     publisher = "PKief";
-    version = "5.40.0";
-    hash = "sha256-VbVl8gCIGr/YB7r5vlL85F/VL+8BO6cbD4OUmEzhrgY=";
+    version = "5.41.0";
+    hash = "sha256-gN3h85O5vnjzcuq5BWreIzPGdd7j9I1D0dvQgSNql9I=";
   };
   meta = {
     description = "Material Design Icons for Visual Studio Code";
