From: "Roman Naumann" <namor@hemio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird: fix out-of-date hash
Date: Wed, 11 May 2016 16:38:10 +0000
Message-ID: <15390.patch.cd2c4adbe4fe@nixpkgs.nixlore.dev>
In-Reply-To: <15390@nixpkgs.nixlore.dev>
References: <15390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15390/commits/cd2c4adbe4fe4de4a8a239a0c938199a6673c0ad
X-GitHub-Login: namore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/mailreaders/thunderbird/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
index 27b9d335e27c..cdb52ec8d23f 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://mozilla/thunderbird/releases/${verName}/source/thunderbird-${verName}.source.tar.xz";
-    sha256 = "1wbkj8a0p62mcbxlq8yyzrx51xi65qm8f2ccqiv5pb6qd51b5d0v";
+    sha256 = "0rynfyxgpvfla17zniaq84slc02kg848qawkjmdbnv74y6bkhs8m";
   };
 
   buildInputs = # from firefox30Pkgs.xulrunner, without gstreamer and libvpx
