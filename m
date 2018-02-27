From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webtorrent_desktop: fix meta attributes
Date: Tue, 27 Feb 2018 10:57:36 +0000
Message-ID: <35840.patch.e66511ddd684@nixpkgs.nixlore.dev>
In-Reply-To: <35840@nixpkgs.nixlore.dev>
References: <35840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35840/commits/e66511ddd684498e85233114cf687ddb83e91741
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/webtorrent_desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/webtorrent_desktop/default.nix b/pkgs/applications/video/webtorrent_desktop/default.nix
index 4c64ab0c45b1..bb519ef3dab0 100644
--- a/pkgs/applications/video/webtorrent_desktop/default.nix
+++ b/pkgs/applications/video/webtorrent_desktop/default.nix
@@ -79,7 +79,7 @@
     meta = with stdenv.lib; {
       description = "Streaming torrent app for Mac, Windows, and Linux.";
       homepage = https://webtorrent.io/desktop;
-      licenses = licenses.mit;
+      license = licenses.mit;
       maintainers = [ maintainers.flokli ];
       platforms = [
         "x86_64-linux"
