From: "Mathnerd314" <mathnerd314.gph+hs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] unidings: fix hash
Date: Mon, 19 Oct 2015 02:32:26 +0000
Message-ID: <10470.patch.e0240a4b56e5@nixpkgs.nixlore.dev>
In-Reply-To: <10470@nixpkgs.nixlore.dev>
References: <10470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10470/commits/e0240a4b56e53eeda7b90bbbf052bd5f37a555b3
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/gdouros/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
index b297a020aaec..8ad6068a185a 100644
--- a/pkgs/data/fonts/gdouros/default.nix
+++ b/pkgs/data/fonts/gdouros/default.nix
@@ -15,7 +15,7 @@ let
                   description = "Anatolian Hieroglyphs"; };
     maya = { version = "4.14"; file = "Maya.zip"; sha256 = "0l97racgncrhb96mfbsx8dr5n4j289iy0nnwhxf9b21ns58a9x4f";
              description = "Maya Hieroglyphs"; };
-    unidings = { version = "8.00"; file = "Unidings.zip"; sha256 = "0r5n5jgxcf71x4zfizf1jk9jffyr6waxym8dlmh82bcpjpkx0pl0";
+    unidings = { version = "8.00"; file = "Unidings.zip"; sha256 = "1i0z3mhgj4680188lqpmk7rx3yiz4l7yybb4wq6zk35j75l28irm";
                  description = "Glyphs and Icons for blocks of The Unicode Standard"; };
     musica = { version = "3.12"; file = "Musica.zip"; sha256 = "079vyb0mpxvlcf81d5pqh9dijkcvidfbcyvpbgjpmgzzrrj0q210";
                description = "Musical Notation"; };
