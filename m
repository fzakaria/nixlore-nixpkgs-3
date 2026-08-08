From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/86] vscode-extensions.leanprover.lean4: 0.0.246 -> 0.0.247
Date: Sat, 08 Aug 2026 19:58:19 +0000
Message-ID: <550583.patch.f9fd767d566e@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/f9fd767d566eca3489ead0b14f44f9e9335b4727
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/leanprover.lean4/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
index 07635430773d..04c9f13e753a 100644
--- a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "lean4";
     publisher = "leanprover";
-    version = "0.0.246";
-    hash = "sha256-ts2ir2k7AiDkqIY7SbS7n57xPXZ5qBSweolBNNpQ8Bc=";
+    version = "0.0.247";
+    hash = "sha256-TRXIpoIJd612kalLqjqAutou+4ROJ3sh1gi80iD8JfQ=";
   };
 
   meta = {
