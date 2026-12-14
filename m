From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.quarto.quarto: 1.140.0 -> 1.141.0
Date: Mon, 14 Dec 2026 06:10:34 +0000
Message-ID: <602203.patch.ccd04083d38e@nixpkgs.nixlore.dev>
In-Reply-To: <602203@nixpkgs.nixlore.dev>
References: <602203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602203/commits/ccd04083d38e842226b7f9c79f059944020bc44d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/quarto.quarto/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
index 417f09051f9f..ed5b80d0f81d 100644
--- a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "quarto";
     publisher = "quarto";
-    version = "1.140.0";
-    hash = "sha256-BbZ3ukiQDbW4wtr9Spbk/xZUURepRbRV/BkWEtCD7SI=";
+    version = "1.141.0";
+    hash = "sha256-J/icLv+tdY8i//BbHT/9Idl3Vn6DDP/x1Oi7OwXo5Ns=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/quarto.quarto/changelog";
