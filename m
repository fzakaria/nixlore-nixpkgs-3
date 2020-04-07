From: "Sebastian Nagel" <sebastian.nagel@ncoding.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-autoenv: fix zsh-autoenv-share description
Date: Tue, 07 Apr 2020 15:48:48 +0000
Message-ID: <84618.patch.9a6f1e72e14c@nixpkgs.nixlore.dev>
In-Reply-To: <84618@nixpkgs.nixlore.dev>
References: <84618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84618/commits/9a6f1e72e14c2f6c4a7b387cfe6a621716edf55e
X-GitHub-Login: ch1bo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a copy & paste error in zsh-autoenv-share documentation
---
 pkgs/tools/misc/zsh-autoenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/zsh-autoenv/default.nix b/pkgs/tools/misc/zsh-autoenv/default.nix
index 4b19331f3925..a3afed73f0b0 100644
--- a/pkgs/tools/misc/zsh-autoenv/default.nix
+++ b/pkgs/tools/misc/zsh-autoenv/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
     cat <<SCRIPT > $out/bin/zsh-autoenv-share
     #!${runtimeShell}
-    # Run this script to find the fzf shared folder where all the shell
+    # Run this script to find the zsh-autoenv shared folder where all the shell
     # integration scripts are living.
     echo $out/share/zsh-autoenv
     SCRIPT
