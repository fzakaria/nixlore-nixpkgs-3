From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] phrasendrescher: fix 1.2.2c
Date: Thu, 06 Sep 2018 21:54:16 +0000
Message-ID: <46215.patch.297677c66624@nixpkgs.nixlore.dev>
In-Reply-To: <46215@nixpkgs.nixlore.dev>
References: <46215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46215/commits/297677c66624dd4fc899772441aebf9ea729df92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/phrasendrescher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/phrasendrescher/default.nix b/pkgs/tools/security/phrasendrescher/default.nix
index 7fe5e04660bf..93dc75c1f32d 100644
--- a/pkgs/tools/security/phrasendrescher/default.nix
+++ b/pkgs/tools/security/phrasendrescher/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "phrasendrescher";
-  version = "1.2.2b";
+  version = "1.2.2c";
 
   src = fetchurl {
     url = "http://leidecker.info/projects/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "0anlnjjw8wmvcsbz53xhlq2fna9hfdglmmrvr7granf0ga0r784j";
+    sha256 = "18vg6h294219v14x5zqm8ddmq5amxlbz7pw81lcmpz8v678kwyph";
   };
 
   postPatch = ''
