From: "chamatht" <chamatht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calibre: replace pyqt5_with_qtwebkit with pyqt5
Date: Sun, 09 Feb 2020 10:03:23 +0000
Message-ID: <79608.patch.bb8366587c04@nixpkgs.nixlore.dev>
In-Reply-To: <79608@nixpkgs.nixlore.dev>
References: <79608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79608/commits/bb8366587c0467d4f31d7c8c1bba1dc3d1afe7d8
X-GitHub-Login: chamatht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index fae0588e084b..fc7575ea92ce 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -93,7 +93,7 @@ mkDerivation rec {
       netifaces
       pillow
       python
-      pyqt5_with_qtwebkit
+      pyqt5
       sip
       regex
       msgpack
