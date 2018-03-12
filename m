From: "pjan vandaele" <pjan@pjan.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] updates youtube-dl
Date: Mon, 12 Mar 2018 02:21:16 +0000
Message-ID: <36843.patch.4f84aceabc02@nixpkgs.nixlore.dev>
In-Reply-To: <36843@nixpkgs.nixlore.dev>
References: <36843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36843/commits/4f84aceabc022403f5dc7e4bd4515dbcab11a451
X-GitHub-Login: pjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/youtube-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index 4f082f28a7d4..bd041d8645d4 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -16,11 +16,11 @@ with stdenv.lib;
 buildPythonApplication rec {
 
   name = "youtube-dl-${version}";
-  version = "2018.02.22";
+  version = "2018.03.10";
 
   src = fetchurl {
     url = "https://yt-dl.org/downloads/${version}/${name}.tar.gz";
-    sha256 = "112qmwrkd0cpyx2h20k6y07lw7iixvj8yya7r97h3k1y1py9vbz8";
+    sha256 = "1ibmz91anli1vzkgw2i3h4wf1i8arzd74730ylwcwyg3375xryjb";
   };
 
   nativeBuildInputs = [ makeWrapper ];
