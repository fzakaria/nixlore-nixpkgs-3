From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nottetris2: Add yorickvp as maintainer
Date: Wed, 06 May 2020 00:19:47 +0000
Message-ID: <87028.patch.29d026699b33@nixpkgs.nixlore.dev>
In-Reply-To: <87028@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028/commits/29d026699b3300b44f42102eb13a3b2ba22344cc
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nottetris2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
index 3a7694efc660..dde35e4fe320 100644
--- a/pkgs/games/nottetris2/default.nix
+++ b/pkgs/games/nottetris2/default.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation {
     description = "It's like Tetris, but it's not";
     platforms = platforms.linux;
     license = licenses.wtfpl;
+    maintainers = with maintainers; [ yorickvp ];
     downloadPage = "https://stabyourself.net/nottetris2/";
   };
 
