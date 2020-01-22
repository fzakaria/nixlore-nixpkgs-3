From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cockatrice: add evanjs to maintainers
Date: Wed, 22 Jan 2020 05:38:48 +0000
Message-ID: <78240.patch.f7f41cfd31d7@nixpkgs.nixlore.dev>
In-Reply-To: <78240@nixpkgs.nixlore.dev>
References: <78240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78240/commits/f7f41cfd31d78b1a3916c85a0ab90dd84e3b85d4
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cockatrice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
index 74a4b9a70bff..83ae5816b28d 100644
--- a/pkgs/games/cockatrice/default.nix
+++ b/pkgs/games/cockatrice/default.nix
@@ -23,7 +23,7 @@ mkDerivation rec {
     homepage = "https://github.com/Cockatrice/Cockatrice";
     description = "A cross-platform virtual tabletop for multiplayer card games";
     license = stdenv.lib.licenses.gpl2;
-    maintainers = with stdenv.lib.maintainers; [ ];
+    maintainers = with stdenv.lib.maintainers; [ evanjs ];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
