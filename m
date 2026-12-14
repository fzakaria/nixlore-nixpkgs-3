From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] vimPlugins.codecompanion-nvim: 20.5.0 -> 20.6.0
Date: Mon, 14 Dec 2026 17:15:56 +0000
Message-ID: <602402.patch.b11bd9547ddb@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/b11bd9547ddbc609ef67621ca9fe6eb2afb0c71b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/olimorris/codecompanion.nvim/releases/tag/v20.6.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 960f80646b76..b1e2a9bb2862 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3653,12 +3653,12 @@ final: prev: {
 
   codecompanion-nvim = buildVimPlugin {
     pname = "codecompanion.nvim";
-    version = "20.5.0";
+    version = "20.6.0";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "codecompanion.nvim";
-      tag = "v20.5.0";
-      hash = "sha256-0I/ejap4J5Y6aBFbIsPUpQTdrAg8Q6aXOayYk/82SmQ=";
+      tag = "v20.6.0";
+      hash = "sha256-hB86aPFbKRnE6zyjB7De2lKWlJqzuOR1pM8Re0M+Iq0=";
     };
     meta.homepage = "https://github.com/olimorris/codecompanion.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
