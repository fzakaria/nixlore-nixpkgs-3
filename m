From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.detachhead.basedpyright: 1.40.2 -> 1.40.3
Date: Sun, 27 Dec 2026 03:32:30 +0000
Message-ID: <607878.patch.eded7aa17344@nixpkgs.nixlore.dev>
In-Reply-To: <607878@nixpkgs.nixlore.dev>
References: <607878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607878/commits/eded7aa17344769d7b8f8b18720126cd038ad4d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/detachhead.basedpyright/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/detachhead.basedpyright/default.nix b/pkgs/applications/editors/vscode/extensions/detachhead.basedpyright/default.nix
index 3ac4b5d94dc6..36abfaba1fd5 100644
--- a/pkgs/applications/editors/vscode/extensions/detachhead.basedpyright/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/detachhead.basedpyright/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "basedpyright";
     publisher = "detachhead";
-    version = "1.40.2";
-    hash = "sha256-nIewuZJxTKL5KYy36YvaYhYS8O6WEhqOd+5/zMzi81E=";
+    version = "1.40.3";
+    hash = "sha256-QW1CGzuYk1GBsHF0T8xtr8XUs60a8KGkHsHkjfAP8mk=";
   };
   meta = {
     changelog = "https://github.com/detachhead/basedpyright/releases";
