From: "Pierre Chevalier" <pierrechevalier83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh: specify the type of enableAutosuggestions option
Date: Sat, 18 Nov 2017 13:34:58 +0000
Message-ID: <31795.patch.c62f9fcc023c@nixpkgs.nixlore.dev>
In-Reply-To: <31795@nixpkgs.nixlore.dev>
References: <31795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31795/commits/c62f9fcc023cc097c8066295efb639695d8452b9
X-GitHub-Login: pierrechevalier83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply a small inconsistency I picked up when reading that file.
---
 nixos/modules/programs/zsh/zsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 615e54c326b7..6fb1346bbb33 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -89,8 +89,8 @@ in
         description = ''
           Enable zsh-autosuggestions
         '';
+        type = types.bool;
       };
-
     };
 
   };
