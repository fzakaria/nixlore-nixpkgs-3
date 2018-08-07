From: "Unknown" <khronosforce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quakespasm: 0.92.1 -> 0.93.1
Date: Tue, 07 Aug 2018 05:24:46 +0000
Message-ID: <44591.patch.012203ecee04@nixpkgs.nixlore.dev>
In-Reply-To: <44591@nixpkgs.nixlore.dev>
References: <44591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44591/commits/012203ecee0482af40375552fc91e1d3e0b84f93
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
index 45c3deef172f..f61b0e237925 100644
--- a/pkgs/games/quakespasm/default.nix
+++ b/pkgs/games/quakespasm/default.nix
@@ -1,12 +1,12 @@
 { stdenv, SDL, fetchurl, gzip, libvorbis, libmad }:
 stdenv.mkDerivation rec {
   name = "quakespasm-${version}";
-  majorVersion = "0.92";
+  majorVersion = "0.93";
   version = "${majorVersion}.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/quakespasm/quakespasm-${version}.tgz";
-    sha256 = "0vhycjg97sn4cd85ph6qz68rplzrm4apijdkrlj9mycnqjv5l100";
+    sha256 = "1bimv18f6rzhyjz78yvw2vqr5n0kdqbcqmq7cb3m951xgsxfcgpd";
   };
 
   sourceRoot = "${name}/Quake";
