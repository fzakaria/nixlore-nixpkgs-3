From: "qolii" <qoli@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Switch zsh-git-prompt to new fork.
Date: Wed, 06 Mar 2019 22:31:17 +0000
Message-ID: <56996.patch.f4d1a4e899a6@nixpkgs.nixlore.dev>
In-Reply-To: <56996@nixpkgs.nixlore.dev>
References: <56996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56996/commits/f4d1a4e899a6fdf9ec2a270b69820bb0285990ba
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-git-prompt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-git-prompt/default.nix b/pkgs/shells/zsh/zsh-git-prompt/default.nix
index 761ad071da95..3ba4144b3eb1 100644
--- a/pkgs/shells/zsh/zsh-git-prompt/default.nix
+++ b/pkgs/shells/zsh/zsh-git-prompt/default.nix
@@ -38,9 +38,9 @@ haskellPackages.callPackage
      pname = "zsh-git-prompt";
      version = "0.5";
      src = fetchgit {
-       url = "https://github.com/olivierverdier/zsh-git-prompt.git";
-       rev = "0a6c8b610e799040b612db8888945f502a2ddd9d";
-       sha256 = "19x1gf1r6l7r6i7vhhsgzcbdlnr648jx8j84nk2zv1b8igh205hw";
+       url = "https://github.com/starcraftman/zsh-git-prompt.git";
+       rev = "11b83ba3b85d14c66cf2ab79faefab6d838da28e";
+       sha256 = "04aylsjfb03ckw219plkzpyiq4j9g66bjxa5pa56h1p7df6pjssb";
      };
      prePatch = ''
         substituteInPlace zshrc.sh                       \
