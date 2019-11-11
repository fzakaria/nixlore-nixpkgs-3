From: "William R. Arellano" <warellano@stackbuilders.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dotenv: remove from broken packages
Date: Mon, 11 Nov 2019 22:04:19 +0000
Message-ID: <73256.patch.0e90ebf22222@nixpkgs.nixlore.dev>
In-Reply-To: <73256@nixpkgs.nixlore.dev>
References: <73256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73256/commits/0e90ebf2222222b1cc132a27a8f0b1e510c45a4c
X-GitHub-Login: cptrodolfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 6c62c84266c7..3580dd820f9a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4311,7 +4311,6 @@ broken-packages:
   - domplate
   - dot-linker
   - dot2graphml
-  - dotenv
   - dotfs
   - doublify-toolkit
   - dovin
