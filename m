From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/45] vscode-extensions.vitaliymaz.vscode-svg-previewer: 0.7.0 -> 0.8.0
Date: Sat, 08 Aug 2026 19:58:20 +0000
Message-ID: <550583.patch.c0d41b90f828@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/c0d41b90f8282df75fbc0bb183e6d97e0acb4536
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 48cf4698c6f1..f693794a71f2 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5149,8 +5149,8 @@ let
         mktplcRef = {
           name = "vscode-svg-previewer";
           publisher = "vitaliymaz";
-          version = "0.7.0";
-          hash = "sha256-iX+Js2Pqz1gLDwrihuYtDwQG4ek7GiOhL3M0j3jHF/Y=";
+          version = "0.8.0";
+          hash = "sha256-1+K8k6gGBTUDzVIdIrjldeHzdoyUvSH30QMh4pabfNY=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/vitaliymaz.vscode-svg-previewer/changelog";
