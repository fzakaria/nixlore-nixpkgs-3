From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Newer haskell cmdlib version 0.3.6 is no longer marked as broken.
Date: Tue, 18 Aug 2015 04:15:54 +0000
Message-ID: <9316.patch.3abea1ad091a@nixpkgs.nixlore.dev>
In-Reply-To: <9316@nixpkgs.nixlore.dev>
References: <9316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9316/commits/3abea1ad091a053ead576df08f211bd813b579c7
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index cbc9ed32f768..574c3adb15d7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -175,7 +175,6 @@ self: super: {
                                           self.webkitgtk3-javascriptcore ];
 
   # contacted maintainer by e-mail
-  cmdlib = markBrokenVersion "0.3.5" super.cmdlib;
   darcs-fastconvert = dontDistribute super.darcs-fastconvert;
   ivory-backend-c = dontDistribute super.ivory-backend-c;
   ivory-bitdata = dontDistribute super.ivory-bitdata;
