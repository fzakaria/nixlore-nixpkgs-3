From: "zehuajun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lark-cli: fix changelog URL
Date: Sat, 02 Jan 2027 15:41:03 +0000
Message-ID: <610660.patch.a4dd31e28140@nixpkgs.nixlore.dev>
In-Reply-To: <610660@nixpkgs.nixlore.dev>
References: <610660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610660/commits/a4dd31e28140abc08a26490ab8c4a4d2c03f0caf
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lark-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index f8d0df4722be..85f3ef88b0d4 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -45,7 +45,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "The official CLI for Lark/Feishu open platform";
     homepage = "https://github.com/larksuite/cli";
-    changelog = "https://github.com/larksuite/cli/releases/tag/v${finalAttrs.src.tag}";
+    changelog = "https://github.com/larksuite/cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ zehuajun ];
     mainProgram = "lark-cli";
