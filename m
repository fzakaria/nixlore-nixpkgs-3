From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplify convoluted path to autojump.zsh
Date: Sun, 22 Mar 2015 05:45:28 +0000
Message-ID: <6929.patch.ad7bb0d129fe@nixpkgs.nixlore.dev>
In-Reply-To: <6929@nixpkgs.nixlore.dev>
References: <6929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6929/commits/ad7bb0d129fef341b3923b9a7d0e171da7b1b8d3
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/autojump/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/autojump/default.nix b/pkgs/tools/misc/autojump/default.nix
index 5f5baa17d425..3bd44fb07b7e 100644
--- a/pkgs/tools/misc/autojump/default.nix
+++ b/pkgs/tools/misc/autojump/default.nix
@@ -24,7 +24,7 @@ in
 
       # FIXME: What's the right place for `autojump.zsh'?
       # This can be used as a workaround in .zshrc:
-      # . $(dirname $(readlink -f $HOME/.nix-profile/bin/autojump))/../share/autojump/autojump.zsh
+      # . $HOME/.nix-profile/share/autojump/autojump.zsh
     '';
 
     meta = {
