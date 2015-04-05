From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: zdfmediathk: include the version within the name
Date: Sun, 05 Apr 2015 12:04:17 +0000
Message-ID: <7177.patch.cee329735200@nixpkgs.nixlore.dev>
In-Reply-To: <7177@nixpkgs.nixlore.dev>
References: <7177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7177/commits/cee32973520011f54c3e43f7b3760d410e10851f
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/zdfmediathk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/zdfmediathk/default.nix b/pkgs/applications/video/zdfmediathk/default.nix
index 74a203dc919c..063420751823 100644
--- a/pkgs/applications/video/zdfmediathk/default.nix
+++ b/pkgs/applications/video/zdfmediathk/default.nix
@@ -5,7 +5,7 @@ with stdenv;
 mkDerivation rec {
 
   version = "9";
-  name = "zdfmediathk";
+  name = "zdfmediathk-${version}";
   src = fetchurl {
     url = "http://downloads.sourceforge.net/project/zdfmediathk/Mediathek/Mediathek%209/MediathekView_${version}.zip";
     sha256 = "1wff0igr33z9p1mjw7yvb6658smdwnp22dv8klz0y8qg116wx7a4";
