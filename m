From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vacuum-graphviz: add jailbreak
Date: Fri, 04 Apr 2014 13:05:18 +0000
Message-ID: <2123.patch.d89138f6ac1c@nixpkgs.nixlore.dev>
In-Reply-To: <2123@nixpkgs.nixlore.dev>
References: <2123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2123/commits/d89138f6ac1c7047c0ef496d8fd37f07bbab9dba
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/vacuum-graphviz/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/vacuum-graphviz/default.nix b/pkgs/development/libraries/haskell/vacuum-graphviz/default.nix
index 3810512756f0..2db9e3c83c12 100644
--- a/pkgs/development/libraries/haskell/vacuum-graphviz/default.nix
+++ b/pkgs/development/libraries/haskell/vacuum-graphviz/default.nix
@@ -5,6 +5,7 @@ cabal.mkDerivation (self: {
   version = "2.1.0.1";
   sha256 = "093ba6n30a6gyifnk3bd50rkx8qldjqq9vsk92pnq152ibs36b2m";
   buildDepends = [ filepath graphviz vacuum ];
+  jailbreak = true;
   meta = {
     description = "A library for transforming vacuum graphs into GraphViz output";
     license = self.stdenv.lib.licenses.gpl3;
