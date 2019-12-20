From: "Aditya Manthramurthy" <aditya.mmy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] haskellPackages.postgresql-simple-url: mark unbroken
Date: Fri, 20 Dec 2019 10:11:05 +0000
Message-ID: <76087.patch.556914e62281@nixpkgs.nixlore.dev>
In-Reply-To: <76087@nixpkgs.nixlore.dev>
References: <76087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76087/commits/556914e6228172e421f1ac0553b6092ee62195c2
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine now.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index a8f53b1ef5a7..9a2578c73648 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -8065,7 +8065,6 @@ broken-packages:
   - postgresql-simple-queue
   - postgresql-simple-sop
   - postgresql-simple-typed
-  - postgresql-simple-url
   - postgresql-typed
   - postgresql-typed-lifted
   - postgrest
