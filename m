From: "Stefano Probst" <senden9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update oh-my-zsh.xml
Date: Thu, 13 Dec 2018 14:54:28 +0000
Message-ID: <51945.patch.d95dc9697e4f@nixpkgs.nixlore.dev>
In-Reply-To: <51945@nixpkgs.nixlore.dev>
References: <51945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51945/commits/d95dc9697e4f527bffafa7584b85be0692e40345
X-GitHub-Login: senden9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change name of the parameter to match https://github.com/NixOS/nixpkgs/blob/3d4cb55b718cfab054e86e864c90220d040d1935/nixos/modules/programs/zsh/oh-my-zsh.nix
---
 nixos/modules/programs/zsh/oh-my-zsh.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/oh-my-zsh.xml b/nixos/modules/programs/zsh/oh-my-zsh.xml
index 5cf690c1a560..0baf19447396 100644
--- a/nixos/modules/programs/zsh/oh-my-zsh.xml
+++ b/nixos/modules/programs/zsh/oh-my-zsh.xml
@@ -19,7 +19,7 @@
    configuration format of <literal>oh-my-zsh</literal>.
 <programlisting>
 {
-  programs.ohMyZsh = {
+  programs.zsh.ohMyZsh = {
     enable = true;
     plugins = [ "git" "python" "man" ];
     theme = "agnoster";
