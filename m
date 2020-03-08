From: "Greg Hale" <imalsogreg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove snap from broken packages list
Date: Sun, 08 Mar 2020 15:51:49 +0000
Message-ID: <82059.patch.e061f9de1878@nixpkgs.nixlore.dev>
In-Reply-To: <82059@nixpkgs.nixlore.dev>
References: <82059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82059/commits/e061f9de187871750e26cd8e8eb7085e79e1c9d6
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 3895e489bf59..74f4f4c21f49 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -9377,7 +9377,6 @@ broken-packages:
   - smuggler
   - snake
   - snake-game
-  - snap
   - snap-accept
   - snap-auth-cli
   - snap-blaze-clay
