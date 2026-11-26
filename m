From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] vscode-extensions.saoudrizwan.claude-dev: 4.1.26 -> 4.1.28
Date: Thu, 26 Nov 2026 14:40:42 +0000
Message-ID: <593662.patch.4b8672602e9c@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/4b8672602e9c784660848114bc30440d02ee980f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144042.UtntnUJgz_BNMIc1fy_PHnMBQzQPjOnjasJT3Zz8vJ4@z>

---
 .../vscode/extensions/saoudrizwan.claude-dev/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
index 77092cb8eb71..bb09531c8d99 100644
--- a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   mktplcRef = {
     name = "claude-dev";
     publisher = "saoudrizwan";
-    version = "4.1.26";
-    hash = "sha256-2OpMNQUFLEjnx6VVjnITpTgntrodp+VlE8h9iW31HE0=";
+    version = "4.1.28";
+    hash = "sha256-g7h/ULvoO4GS8/GcKmxpvhJSalitr23LxruKLQ44JYI=";
   };
 
   meta = {
