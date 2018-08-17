From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zsh: make enableGlobalCompInit description less ambiguous
Date: Fri, 17 Aug 2018 21:41:34 +0000
Message-ID: <45281.patch.4e365aa4539c@nixpkgs.nixlore.dev>
In-Reply-To: <45281@nixpkgs.nixlore.dev>
References: <45281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45281/commits/4e365aa4539ccd6c53349f90b7f65b63202928c6
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 0ecf2945a87b..d30b3415411f 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -93,7 +93,7 @@ in
         description = ''
           Enable execution of compinit call for all interactive zsh shells.
 
-          This option can be used if the user wants to extend its
+          This option can be disabled if the user wants to extend its
           <literal>fpath</literal> and a custom <literal>compinit</literal>
           call in the local config is required.
         '';
