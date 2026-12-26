From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux: add r1w1s1 as maintainer
Date: Sat, 26 Dec 2026 03:55:52 +0000
Message-ID: <607495.patch.17d84a9fbf17@nixpkgs.nixlore.dev>
In-Reply-To: <607495@nixpkgs.nixlore.dev>
References: <607495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607495/commits/17d84a9fbf171fb631a1cd9a6e1551844709fd46
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmux/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
index 4dc669d8b88f..0380ae3bf176 100644
--- a/pkgs/by-name/tm/tmux/package.nix
+++ b/pkgs/by-name/tm/tmux/package.nix
@@ -125,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ethancedwards8
       fpletz
+      r1w1s1
     ];
   };
 })
