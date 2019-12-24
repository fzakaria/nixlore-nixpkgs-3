From: "oren" <countoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] vscode-utils/vscodeEnv: fix typo and grammer in the description comment
Date: Tue, 24 Dec 2019 18:18:51 +0000
Message-ID: <76427.patch.e708176d43f1@nixpkgs.nixlore.dev>
In-Reply-To: <76427@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427/commits/e708176d43f11823054d07a1ad8db79e8e5e291c
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/vscodeEnv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/vscodeEnv.nix b/pkgs/misc/vscode-extensions/vscodeEnv.nix
index 395e5307bc17..b2f717ccc3eb 100644
--- a/pkgs/misc/vscode-extensions/vscodeEnv.nix
+++ b/pkgs/misc/vscode-extensions/vscodeEnv.nix
@@ -1,4 +1,4 @@
-#use vscodeWithConfiguration and vscodeExts2nix to create vscode exetuable that when exits(vscode) will update the mutable extension file, which is imported when getting evaluated by nix.
+#Use vscodeWithConfiguration and vscodeExts2nix to create a vscode executable. When the executable exits, it updates the mutable extension file, which is imported when evaluated by Nix later.
 { lib
 , buildEnv
 , writeShellScriptBin
