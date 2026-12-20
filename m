From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.vscode-xml: 0.30.0 -> 0.31.0
Date: Sun, 20 Dec 2026 21:49:40 +0000
Message-ID: <605236.patch.1fbe7b6cfb60@nixpkgs.nixlore.dev>
In-Reply-To: <605236@nixpkgs.nixlore.dev>
References: <605236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605236/commits/1fbe7b6cfb603fb7658c49eaaa39c7f127052d47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/redhat.vscode-xml/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix b/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
index 8af1b23b3a93..67a8d591834e 100644
--- a/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
@@ -11,22 +11,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-gtvQdWmaPlfWQbWpodK2X7Z+dCzvK7N9dE4qpjeFpGo=";
+          hash = "sha256-QPBUlPI4V3Rnw7E+rKK3IqLe/sIAX4zVXtPjZ3OvLAk=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-SBw1+qjZYPE0J8FZwn2sHiRhMlR52nLU1+MLAkW06c4=";
+          hash = "sha256-FrjOWRn5lSJDMGUZOZ4txBXYSAWbd+dKnD0Rpr2tEwY=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-x3a0/JKAu8Fev03gW5w7beN7PWW3BLefZVegiVySwEE=";
+          hash = "sha256-xghkmjrRUMvOSZrQJafTiG6Xti+FAhkGAu3aSoVtFxM=";
         };
       };
     in
     {
       publisher = "redhat";
       name = "vscode-xml";
-      version = "0.30.0";
+      version = "0.31.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system} or { };
 
