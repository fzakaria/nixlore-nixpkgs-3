From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] haskell-hask: mark broken
Date: Mon, 29 Dec 2014 00:26:58 +0000
Message-ID: <5496.patch.f5f3c5b5f606@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/f5f3c5b5f6067dc0f925cf6d8811d7a8b2500a65
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.cryp.to/build/298269/nixlog/1/raw
---
 pkgs/development/libraries/haskell/hask/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/hask/default.nix b/pkgs/development/libraries/haskell/hask/default.nix
index 6a9796b596e6..3162a4fb7e4b 100644
--- a/pkgs/development/libraries/haskell/hask/default.nix
+++ b/pkgs/development/libraries/haskell/hask/default.nix
@@ -12,5 +12,6 @@ cabal.mkDerivation (self: {
     description = "Categories";
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
+    broken = true;
   };
 })
