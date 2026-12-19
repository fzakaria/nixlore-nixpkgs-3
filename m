From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.oxc.oxc-vscode: 1.64.1 -> 1.64.2
Date: Sat, 19 Dec 2026 12:37:14 +0000
Message-ID: <604629.patch.68b79ea3fcc3@nixpkgs.nixlore.dev>
In-Reply-To: <604629@nixpkgs.nixlore.dev>
References: <604629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604629/commits/68b79ea3fcc3ab5b70b68216a566306e7b39358e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/oxc.oxc-vscode/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/oxc.oxc-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/oxc.oxc-vscode/default.nix
index b7d3f925ddd5..2f5f77327d49 100644
--- a/pkgs/applications/editors/vscode/extensions/oxc.oxc-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/oxc.oxc-vscode/default.nix
@@ -10,8 +10,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "oxc";
     name = "oxc-vscode";
-    version = "1.64.1";
-    hash = "sha256-ce6NoAotTF1u5vFzh8Slmzg6PIZcgAPrMc6IsH7MhdA=";
+    version = "1.64.2";
+    hash = "sha256-obMyEjv3Xyv2c1BR1b9O7eyNZ84MxlL+rB7kw2dJNk0=";
   };
 
   nativeBuildInputs = [
