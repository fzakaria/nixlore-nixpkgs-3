From: "Thomas Pham" <thomas.pham@ithings.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update license to unfree
Date: Fri, 19 Jan 2018 17:20:17 +0000
Message-ID: <34053.patch.53682b90943e@nixpkgs.nixlore.dev>
In-Reply-To: <34053@nixpkgs.nixlore.dev>
References: <34053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34053/commits/53682b90943e2b5387fcc92c1b7545ea52dbd527
X-GitHub-Login: thpham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/serviio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/serviio/default.nix b/pkgs/servers/serviio/default.nix
index 0c956a6c7573..876cc01592e9 100644
--- a/pkgs/servers/serviio/default.nix
+++ b/pkgs/servers/serviio/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
       Serviio is a free media server. It allows you to stream your media files (music, video or images)
       to any DLNA-certified renderer device (e.g. a TV set, Bluray player, games console) on your home network.
     '';
-    license = licenses.free;
+    license = licenses.unfree;
     maintainers = [ maintainers.thpham ];
     platforms = platforms.linux;
   };
