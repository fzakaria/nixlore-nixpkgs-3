From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.james-yu.latex-workshop: 10.20.1 -> 10.21.1
Date: Sat, 02 Jan 2027 07:10:29 +0000
Message-ID: <610465.patch.2cfe28a044c7@nixpkgs.nixlore.dev>
In-Reply-To: <610465@nixpkgs.nixlore.dev>
References: <610465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610465/commits/2cfe28a044c7d35f1210089d2b3c0a775ad9be65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/james-yu.latex-workshop/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/james-yu.latex-workshop/default.nix b/pkgs/applications/editors/vscode/extensions/james-yu.latex-workshop/default.nix
index db679c567bcd..5021ccc83257 100644
--- a/pkgs/applications/editors/vscode/extensions/james-yu.latex-workshop/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/james-yu.latex-workshop/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "latex-workshop";
     publisher = "James-Yu";
-    version = "10.20.1";
-    hash = "sha256-Ojl/qXmKQwIVq9e6L1km8XjbrFB9Nh7R7GD0e3D1a5A=";
+    version = "10.21.1";
+    hash = "sha256-CbuzZAZLeKiQTWev+H9JnqgeVKfsov0yzFUCCEG75xw=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/James-Yu.latex-workshop/changelog";
