From: "Kosyrev Serge" <_deepfire@feelingofgreen.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] ghc8 | config: parsers: jailbreak
Date: Mon, 02 May 2016 16:01:34 +0000
Message-ID: <15167.patch.4015f60d1ddb@nixpkgs.nixlore.dev>
In-Reply-To: <15167@nixpkgs.nixlore.dev>
References: <15167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15167/commits/4015f60d1ddbe67f5a4558c0083db27f622fb8d0
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
index f859a2387ee3..8e2f72d5f535 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
@@ -101,4 +101,6 @@ self: super: {
 
   monads-tf      = doJailbreak super.monads-tf;
 
+  parsers        = doJailbreak super.parsers;
+
 }
