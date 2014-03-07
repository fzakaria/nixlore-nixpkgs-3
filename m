From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] praat: set meta.platforms to linux
Date: Fri, 07 Mar 2014 14:02:55 +0000
Message-ID: <1892.patch.3e67e74d99a5@nixpkgs.nixlore.dev>
In-Reply-To: <1892@nixpkgs.nixlore.dev>
References: <1892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1892/commits/3e67e74d99a5101a8c8175ad40cfda5d4f0a4f98
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/praat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/praat/default.nix b/pkgs/applications/audio/praat/default.nix
index 0c89f92edb5c..b8a283125fc4 100644
--- a/pkgs/applications/audio/praat/default.nix
+++ b/pkgs/applications/audio/praat/default.nix
@@ -23,5 +23,6 @@ stdenv.mkDerivation {
     description = "Doing phonetics by computer";
     homepage = http://www.fon.hum.uva.nl/praat/;
     license = "GPLv2+"; # Has some 3rd-party code in it though
+    platforms = stdenv.lib.platforms.linux;
   };
 }
