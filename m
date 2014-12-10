From: "Trevor L. McDonell" <tmcdonell@cse.unsw.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update c2hs to 0.20.1
Date: Wed, 10 Dec 2014 21:05:00 +0000
Message-ID: <5285.patch.01d274e7bd75@nixpkgs.nixlore.dev>
In-Reply-To: <5285@nixpkgs.nixlore.dev>
References: <5285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5285/commits/01d274e7bd75a485519d066ffd7bb0608e4344a4
X-GitHub-Login: tmcdonell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/c2hs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/haskell/c2hs/default.nix b/pkgs/development/tools/haskell/c2hs/default.nix
index fe8992e9989f..830283d6420a 100644
--- a/pkgs/development/tools/haskell/c2hs/default.nix
+++ b/pkgs/development/tools/haskell/c2hs/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "c2hs";
-  version = "0.19.1";
-  sha256 = "18vk4q43bn4n59mcjid382dlm113nwll94hsqhqvk52sp1jkmjn3";
+  version = "0.20.1";
+  sha256 = "1w2w9zxirzjd5lniwqakq59glgsh4mw3565x2l9qrin0bfjxkn3h";
   isLibrary = false;
   isExecutable = true;
   buildDepends = [ dlist filepath languageC ];
