From: =?utf-8?q?Stefan_G=C3=B6tz?= <stefan.goetz@uni-ulm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] youtube-dl: 2016.07.16 -> 2016.09.18
Date: Sun, 18 Sep 2016 12:04:49 +0000
Message-ID: <18723.patch.2f083df65656@nixpkgs.nixlore.dev>
In-Reply-To: <18723@nixpkgs.nixlore.dev>
References: <18723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18723/commits/2f083df656569e7bc09d7b228ca9c71caf6f6dca
X-GitHub-Login: goetzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/youtube-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index a4f837bf8330..3a675704ac5e 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -14,11 +14,11 @@ with stdenv.lib;
 buildPythonApplication rec {
 
   name = "youtube-dl-${version}";
-  version = "2016.07.16";
+  version = "2016.09.18";
 
   src = fetchurl {
     url = "https://yt-dl.org/downloads/${version}/${name}.tar.gz";
-    sha256 = "017x2hqc2bacypjmn9ac9f91y9y6afydl0z7dich5l627494hvfg";
+    sha256 = "c6482194cc64c8031df175762f3653cc44e40a83d23a2020314e55cdd9a75c02";
   };
 
   buildInputs = [ makeWrapper zip ] ++ optional generateManPage pandoc;
