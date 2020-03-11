From: "Greg Hale" <imalsogreg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] Remove snap from broken packages list
Date: Wed, 11 Mar 2020 21:42:22 +0000
Message-ID: <82345.patch.14f213a00788@nixpkgs.nixlore.dev>
In-Reply-To: <82345@nixpkgs.nixlore.dev>
References: <82345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82345/commits/14f213a0078815e83795eb1cc4a400853762ee24
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index c5f23ed60c7e..73bc8a2f54fd 100644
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
