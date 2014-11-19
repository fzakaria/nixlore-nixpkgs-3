From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] beret: fix checksum
Date: Wed, 19 Nov 2014 12:49:31 +0000
Message-ID: <5046.patch.daa9e53e2698@nixpkgs.nixlore.dev>
In-Reply-To: <5046@nixpkgs.nixlore.dev>
References: <5046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5046/commits/daa9e53e2698bc900ce866706649b5aa8b2472b8
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/beret/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/beret/default.nix b/pkgs/games/beret/default.nix
index a92fe4d7c672..a3ffaf0df623 100644
--- a/pkgs/games/beret/default.nix
+++ b/pkgs/games/beret/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
   src = fetchurl {
     url = https://gitorious.org/beret/beret/archive-tarball/ae029777;
     name = "beret-1.2.0.tar.gz";
-    sha256 = "0md00ipacvz5mq8q83h7xbzycnwympr06pc1n5c351swjvyw0ysx";
+    sha256 = "14283p27y7g8dq9is7n8zlfslv370pia414frp18722279ps6gqp";
   };
 
   installPhase = ''
