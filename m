From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lushtags: fix build
Date: Fri, 07 Feb 2014 12:22:09 +0000
Message-ID: <1701.patch.b47035175eb6@nixpkgs.nixlore.dev>
In-Reply-To: <1701@nixpkgs.nixlore.dev>
References: <1701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1701/commits/b47035175eb606236499abfaef5d88b70f269923
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/lushtags/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/lushtags/default.nix b/pkgs/development/libraries/haskell/lushtags/default.nix
index c9623c818daf..0ca9981210ca 100644
--- a/pkgs/development/libraries/haskell/lushtags/default.nix
+++ b/pkgs/development/libraries/haskell/lushtags/default.nix
@@ -6,6 +6,7 @@ cabal.mkDerivation (self: {
   sha256 = "0325c064nsczypapvwdchx7x5n69jxjbyjs90ah7q5ydxbjl6w9c";
   isLibrary = false;
   isExecutable = true;
+  jailbreak = true;
   buildDepends = [ haskellSrcExts text vector ];
   meta = {
     homepage = "https://github.com/bitc/lushtags";
