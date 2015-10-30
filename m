From: "leenaars" <michiel.ml@nlnet.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Added Linux as confirmed platform
Date: Fri, 30 Oct 2015 23:37:26 +0000
Message-ID: <10732.patch.cddbb0fa4788@nixpkgs.nixlore.dev>
In-Reply-To: <10732@nixpkgs.nixlore.dev>
References: <10732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10732/commits/cddbb0fa4788d9ea19971cbf78f37937f2471020
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/armagetronad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
index e70d4c7b5965..cbbd963f2eeb 100644
--- a/pkgs/games/armagetronad/default.nix
+++ b/pkgs/games/armagetronad/default.nix
@@ -22,5 +22,6 @@ stdenv.mkDerivation {
     homepage = http://armagetronad.org;
     description = "An multiplayer networked arcade racing game in 3D similar to Tron";
     license = stdenv.lib.licenses.gpl2;
+    platforms = platforms.linux;
   };
 }
