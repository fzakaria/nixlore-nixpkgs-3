From: "Lengyel Balazs" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix manual
Date: Tue, 16 Jan 2018 20:18:35 +0000
Message-ID: <33952.patch.78dd0beb2307@nixpkgs.nixlore.dev>
In-Reply-To: <33952@nixpkgs.nixlore.dev>
References: <33952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33952/commits/78dd0beb23077a3045545a97ace3ea6ad7dab139
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken by: https://github.com/NixOS/nixpkgs/commit/b55d4c0564b0bde4cbc0c01b6ba7a1276382335a
---
 nixos/modules/programs/zsh/oh-my-zsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/oh-my-zsh.nix b/nixos/modules/programs/zsh/oh-my-zsh.nix
index b7834fa5f872..8bd0f8406269 100644
--- a/nixos/modules/programs/zsh/oh-my-zsh.nix
+++ b/nixos/modules/programs/zsh/oh-my-zsh.nix
@@ -54,7 +54,7 @@ in
           type = types.str;
           description = ''
             Cache directory to be used by `oh-my-zsh`.
-            Default is /nix/store/<oh-my-zsh>/cache.
+            Default is /nix/store/&#60;oh-my-zsh&#62;/cache.
           '';
         };
       };
