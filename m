From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.saoudrizwan.claude-dev: 4.1.28 -> 4.1.30
Date: Sat, 19 Dec 2026 23:45:31 +0000
Message-ID: <604853.patch.7ff644ad2873@nixpkgs.nixlore.dev>
In-Reply-To: <604853@nixpkgs.nixlore.dev>
References: <604853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604853/commits/7ff644ad28738bfe58437096c5ed14b01a3c96a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/saoudrizwan.claude-dev/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
index bb09531c8d99..ff403ebbf497 100644
--- a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   mktplcRef = {
     name = "claude-dev";
     publisher = "saoudrizwan";
-    version = "4.1.28";
-    hash = "sha256-g7h/ULvoO4GS8/GcKmxpvhJSalitr23LxruKLQ44JYI=";
+    version = "4.1.30";
+    hash = "sha256-c/OXf/8HRiOcTRCE0lFo54t9l3fP8BTHJujOziub7Ic=";
   };
 
   meta = {
