From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.johnpapa.winteriscoming: 1.5.0 -> 1.5.1
Date: Fri, 01 Jan 2027 10:55:07 +0000
Message-ID: <610106.patch.3ed14e3b7f70@nixpkgs.nixlore.dev>
In-Reply-To: <610106@nixpkgs.nixlore.dev>
References: <610106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610106/commits/3ed14e3b7f705d5706eec08150ba429200efacac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/johnpapa.winteriscoming/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/johnpapa.winteriscoming/default.nix b/pkgs/applications/editors/vscode/extensions/johnpapa.winteriscoming/default.nix
index 988dc140626d..81c0c530659b 100644
--- a/pkgs/applications/editors/vscode/extensions/johnpapa.winteriscoming/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/johnpapa.winteriscoming/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "winteriscoming";
     publisher = "johnpapa";
-    version = "1.5.0";
-    hash = "sha256-Q7FqtzCatqwpDqh9h3iMJmPMeebaBkIX8lDcF3Sgqa8=";
+    version = "1.5.1";
+    hash = "sha256-rXQ/XII1fi/oVj+ZjoiBADSnM2m97/AtD8/eBMzQt28=";
   };
   meta = {
     description = "Preferred dark/light themes by John Papa";
