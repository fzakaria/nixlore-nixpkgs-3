From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.castwide.solargraph: 0.25.0 -> 0.26.0
Date: Sun, 27 Dec 2026 20:48:31 +0000
Message-ID: <608210.patch.a214cea351ac@nixpkgs.nixlore.dev>
In-Reply-To: <608210@nixpkgs.nixlore.dev>
References: <608210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608210/commits/a214cea351ac704cfde54c1f10c1b65da91969d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/castwide.solargraph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/castwide.solargraph/default.nix b/pkgs/applications/editors/vscode/extensions/castwide.solargraph/default.nix
index 0f1084cd9a24..eab317602257 100644
--- a/pkgs/applications/editors/vscode/extensions/castwide.solargraph/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/castwide.solargraph/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "solargraph";
     publisher = "castwide";
-    version = "0.25.0";
-    hash = "sha256-5SmCkHGCS8dYfdSm3NRk091jH44m+7kkj+VL84YKM4g=";
+    version = "0.26.0";
+    hash = "sha256-Jta5ZTBDHIFxYyBXdbM2MJBLPSyZWnD/qbMpoxpodhI=";
   };
   meta = {
     description = "Ruby language server featuring code completion, intellisense, and inline documentation";
