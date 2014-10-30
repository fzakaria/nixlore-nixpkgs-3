From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add maintainer to gloss-banana
Date: Thu, 30 Oct 2014 19:48:08 +0000
Message-ID: <4735.patch.0fb654896078@nixpkgs.nixlore.dev>
In-Reply-To: <4735@nixpkgs.nixlore.dev>
References: <4735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4735/commits/0fb65489607873a0804696868a87b5ace97dea19
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/gloss-banana/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/gloss-banana/default.nix b/pkgs/development/libraries/haskell/gloss-banana/default.nix
index 0f7979968d09..7edbb8649f9a 100644
--- a/pkgs/development/libraries/haskell/gloss-banana/default.nix
+++ b/pkgs/development/libraries/haskell/gloss-banana/default.nix
@@ -12,5 +12,6 @@ cabal.mkDerivation (self: {
     description = "An Interface for gloss in terms of a reactive-banana Behavior";
     license = self.stdenv.lib.licenses.gpl3;
     platforms = self.ghc.meta.platforms;
+    maintainers = with self.stdenv.lib.maintainers; [ twey ];
   };
 })
