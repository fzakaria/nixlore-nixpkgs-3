From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] frogatto: remove unnecessary bash dependency
Date: Thu, 27 Dec 2018 20:45:24 +0000
Message-ID: <52989.patch.6c344f92620a@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989/commits/6c344f92620a8b7a42a935d217436218fda338c9
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frogatto/engine.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/frogatto/engine.nix b/pkgs/games/frogatto/engine.nix
index c6a9aa485e21..5cb88455ca9f 100644
--- a/pkgs/games/frogatto/engine.nix
+++ b/pkgs/games/frogatto/engine.nix
@@ -17,7 +17,6 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    bash
     which
     boost
     SDL2
