From: "Kosyrev Serge" <_deepfire@feelingofgreen.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] ghc8 | config: force-layout: jailbreak
Date: Mon, 02 May 2016 16:01:30 +0000
Message-ID: <15167.patch.38f9a1abdffa@nixpkgs.nixlore.dev>
In-Reply-To: <15167@nixpkgs.nixlore.dev>
References: <15167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15167/commits/38f9a1abdffa5136bb5ac99295df32cb7e191a4a
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
index 298d748da979..140ab03479fc 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
@@ -84,4 +84,6 @@ self: super: {
 
   foldl          = doJailbreak super.foldl;
 
+  force-layout   = doJailbreak super.force-layout;
+
 }
