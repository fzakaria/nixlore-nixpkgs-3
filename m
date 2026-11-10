From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-azuretools.vscode-bicep: 0.48.1 -> 0.50.24
Date: Tue, 10 Nov 2026 14:04:53 +0000
Message-ID: <586105.patch.bdbc5e0c872c@nixpkgs.nixlore.dev>
In-Reply-To: <586105@nixpkgs.nixlore.dev>
References: <586105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586105/commits/bdbc5e0c872c5be609dfe41c441bc1afa55e0692
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-azuretools.vscode-bicep/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix b/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix
index ba5a29198f12..a31dee7475f6 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix
@@ -10,8 +10,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ms-azuretools";
     name = "vscode-bicep";
-    version = "0.48.1";
-    hash = "sha256-KIYjAP4Qc5q6XCiVrDZxPcufwBmVmMfX9kiJ2nYAIBo=";
+    version = "0.50.24";
+    hash = "sha256-Yn3qdB/U6g15o9r415+17tAYfCTMjQ6pHHu2J2/Dm+M=";
   };
 
   buildInputs = [
