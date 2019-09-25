From: "dawidsowa" <49904992+dawidsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] calibre: add feedparser to dependencies
Date: Wed, 25 Sep 2019 22:20:43 +0000
Message-ID: <69437.patch.8b2497219270@nixpkgs.nixlore.dev>
In-Reply-To: <69437@nixpkgs.nixlore.dev>
References: <69437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69437/commits/8b24972192703b38a65452a62979e53af766736f
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index c82b00e66e80..a29c012da16b 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -41,7 +41,7 @@ mkDerivation rec {
     poppler_utils libpng imagemagick libjpeg
     fontconfig podofo qtbase chmlib icu sqlite libusb1 libmtp xdg_utils
   ] ++ (with python2Packages; [
-    apsw cssselect css-parser dateutil dnspython html5-parser lxml mechanize netifaces pillow
+    apsw cssselect css-parser dateutil dnspython feedparser html5-parser lxml mechanize netifaces pillow
     python pyqt5_with_qtwebkit sip
     regex msgpack beautifulsoup4
     # the following are distributed with calibre, but we use upstream instead
