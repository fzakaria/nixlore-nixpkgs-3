From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <cillian.deroiste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] calf: fix src URL (sourceforge->calf-studio-gear.org)
Date: Thu, 28 May 2015 18:01:01 +0000
Message-ID: <8043.patch.8f826c395dc8@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/8f826c395dc88d6eda24ff70aec42917a2ee5196
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c5e423a7765f3c5236ff473a7919418db6fcc87)
---
 pkgs/applications/audio/calf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/calf/default.nix b/pkgs/applications/audio/calf/default.nix
index 5f6538ec4bcb..4ba086d88482 100644
--- a/pkgs/applications/audio/calf/default.nix
+++ b/pkgs/applications/audio/calf/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   version = "0.0.60";
 
   src = fetchurl {
-    url = "mirror://sourceforge/calf/${name}.tar.gz";
+    url = "http://calf-studio-gear.org/files/${name}.tar.gz";
     sha256 = "019fwg00jv217a5r767z7szh7vdrarybac0pr2sk26xp81kibrx9";
   };
 
