From: =?utf-8?q?Stefan_G=C3=B6tz?= <stefan.goetz@uni-ulm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-dl: 2016.11.14.1 -> 2016.11.22
Date: Tue, 22 Nov 2016 19:24:37 +0000
Message-ID: <20634.patch.4bd96a475e28@nixpkgs.nixlore.dev>
In-Reply-To: <20634@nixpkgs.nixlore.dev>
References: <20634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20634/commits/4bd96a475e28a4d3941ed626ddb59655699e4326
X-GitHub-Login: goetzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/youtube-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index fe6838d52000..70719bdfdf1f 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -15,11 +15,11 @@ with stdenv.lib;
 buildPythonApplication rec {
 
   name = "youtube-dl-${version}";
-  version = "2016.11.14.1";
+  version = "2016.11.22";
 
   src = fetchurl {
     url = "https://yt-dl.org/downloads/${version}/${name}.tar.gz";
-    sha256 = "d96b5e5fe7de67ea01c2be746c00dc78ffbf3f74654aa989db8baaf153243537";
+    sha256 = "e8d599c512ce56a6ea46955e2bb8f4471ae8a6f757183212cc49b6dd48d9a282";
   };
 
   buildInputs = [ makeWrapper zip ] ++ optional generateManPage pandoc;
