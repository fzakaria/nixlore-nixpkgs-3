From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] rutorrent: 3.10-beta -> 3.10
Date: Mon, 20 Apr 2020 14:12:16 +0000
Message-ID: <85613.patch.862a4c1593df@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613/commits/862a4c1593df073bd6ccf1f0233b271b754faac3
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/rutorrent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/rutorrent/default.nix b/pkgs/applications/networking/p2p/rutorrent/default.nix
index 06d1fc4dbe81..153298eb5810 100644
--- a/pkgs/applications/networking/p2p/rutorrent/default.nix
+++ b/pkgs/applications/networking/p2p/rutorrent/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rutorrent";
-  version = "3.10-beta";
+  version = "3.10";
 
   src = fetchFromGitHub {
     owner = "Novik";
     repo = "ruTorrent";
     rev = "v${version}";
-    sha256 = "0qim3g6xfl9hdyhg6nfyzn594p5b3wbcdzmifdmfpj4kfngwjv1v";
+    sha256 = "1gnqbvyax8w84frx60adm58ixh6nycpm24lqmqa996sy6fpknmg4";
   };
 
   installPhase = ''
