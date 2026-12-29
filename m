From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.almenon.arepl: 3.0.0 -> 3.0.1
Date: Tue, 29 Dec 2026 20:38:42 +0000
Message-ID: <609100.patch.7cd9d5f31d52@nixpkgs.nixlore.dev>
In-Reply-To: <609100@nixpkgs.nixlore.dev>
References: <609100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609100/commits/7cd9d5f31d52cf73d0ab97fae633783bfd92676d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/almenon.arepl/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/almenon.arepl/default.nix b/pkgs/applications/editors/vscode/extensions/almenon.arepl/default.nix
index 3164d8dda54a..929a0cff2b53 100644
--- a/pkgs/applications/editors/vscode/extensions/almenon.arepl/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/almenon.arepl/default.nix
@@ -6,8 +6,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "arepl";
     publisher = "almenon";
-    version = "3.0.0";
-    hash = "sha256-NadsB/6kUQ7/d9o3rUc7889jO+4MdvBhtyI4UUGpzqk=";
+    version = "3.0.1";
+    hash = "sha256-+Gvd57GLEL5syCJGGRc5rWZdzzpqYC51uN/KALMlFiI=";
   };
 
   meta = {
