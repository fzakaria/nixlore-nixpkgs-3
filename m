From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.sumneko.lua: 3.19.1 -> 3.19.4
Date: Wed, 21 Oct 2026 02:17:08 +0000
Message-ID: <576648.patch.74762ba8e110@nixpkgs.nixlore.dev>
In-Reply-To: <576648@nixpkgs.nixlore.dev>
References: <576648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576648/commits/74762ba8e1107a1759db2376a5877f097608fcb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/sumneko.lua/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix b/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
index a6fc7d95ed52..b4c2a1afd34a 100644
--- a/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "lua";
     publisher = "sumneko";
-    version = "3.19.1";
-    hash = "sha256-Hb9gTIzCjZKYFz5pW3IWo/09Utt1vE6MuCQqwyDYZsQ=";
+    version = "3.19.4";
+    hash = "sha256-zKXuaCIl2sQ0yVcclBq8G57BFyswRuQxVYVF/GQsxhw=";
   };
 
   # Running chmod in runtime will lock up extension
