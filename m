From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/45] vscode-extensions.visualjj.visualjj: 0.37.3 -> 0.38.1
Date: Sat, 08 Aug 2026 19:58:19 +0000
Message-ID: <550583.patch.c7063e368fc0@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/c7063e368fc0c48538cf1c145e4a8982c699c301
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/visualjj.visualjj/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix b/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
index 2548b0dc809d..269175a01b23 100644
--- a/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
@@ -13,22 +13,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-9R3JR4IZF2MYwOshepbdTRjycmXeFKlD6AnTmFS1lxc=";
+          hash = "sha256-WXBVqOKrLrDB2T//Odjnr6OZtVly2bCaaom3WAJ6QxU=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-BSsXaakM/SmeujiBL5ZZ9QrAYdw4R0ldEa5emHMEPq4=";
+          hash = "sha256-WP97YIq1ZRCWTQLAfLXtgEkR4JNL5sHd6q1KVptxejU=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-wRUBX4Nhfr8fX094gS/CX8T9uP90g2td77DjcUE9EWw=";
+          hash = "sha256-kV6+Myb++i8tAoYQoYv9yZeQNioehs9gUij0pvtVfvw=";
         };
       };
     in
     {
       name = "visualjj";
       publisher = "visualjj";
-      version = "0.37.3";
+      version = "0.38.1";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
