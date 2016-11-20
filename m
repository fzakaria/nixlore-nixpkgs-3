From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] haskell-syb: use newer version to compile with ghc-8.2.x
Date: Sun, 20 Nov 2016 16:09:07 +0000
Message-ID: <20576.patch.f8f9fccd3241@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576/commits/f8f9fccd32418d76f572995e1cd4b7bc887630e9
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
index 76f29f37b39a..7e2ffa5a8fce 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
@@ -61,5 +61,6 @@ self: super: {
 
   # Older, LTS-8-based versions don't compile.
   primitive = self.primitive_0_6_2_0;
+  syb = self.syb_0_7;
 
 }
