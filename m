From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/games/terraria.nix
Date: Wed, 27 May 2020 16:48:40 +0000
Message-ID: <89033.patch.56d6eccc0d85@nixpkgs.nixlore.dev>
In-Reply-To: <89033@nixpkgs.nixlore.dev>
References: <89033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89033/commits/56d6eccc0d8515c56f2d01c95ce6888975f0f69e
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: WORLDofPEACE <worldofpeace@protonmail.ch>
---
 nixos/modules/services/games/terraria.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
index 2a99cfc5cc0f..34c8ff137d6a 100644
--- a/nixos/modules/services/games/terraria.nix
+++ b/nixos/modules/services/games/terraria.nix
@@ -115,7 +115,7 @@ in
         type        = types.str;
         default     = "/var/lib/terraria";
         example     = "/srv/terraria";
-        description = "Home directory for terraria.";
+        description = "Path to variable state data directory for terraria.";
       };
     };
   };
