From: "DrawnWren" <drawnwren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oh-my-zsh: change example command
Date: Sun, 23 Apr 2017 21:29:30 +0000
Message-ID: <25162.patch.1d379eb80a52@nixpkgs.nixlore.dev>
In-Reply-To: <25162@nixpkgs.nixlore.dev>
References: <25162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25162/commits/1d379eb80a521fb3610be333f6ace07c5b869ce9
X-GitHub-Login: drawnwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typo in original command. oh-my-zsh-git -> oh-my-zsh
---
 pkgs/shells/oh-my-zsh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/oh-my-zsh/default.nix b/pkgs/shells/oh-my-zsh/default.nix
index ea1aa6ed26cf..8b83e9a37f62 100644
--- a/pkgs/shells/oh-my-zsh/default.nix
+++ b/pkgs/shells/oh-my-zsh/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   To copy the Oh My Zsh configuration file to your home directory, run
   the following command:
 
-    $ cp -v $(nix-env -q --out-path oh-my-zsh-git | cut -d' ' -f3)/share/oh-my-zsh/templates/zshrc.zsh-template ~/.zshrc
+    $ cp -v $(nix-env -q --out-path oh-my-zsh | cut -d' ' -f3)/share/oh-my-zsh/templates/zshrc.zsh-template ~/.zshrc
   '';
   homepage        = "http://ohmyz.sh/";
   license         = licenses.mit;
