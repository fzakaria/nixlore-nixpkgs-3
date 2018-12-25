From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/browsers/luakit/default.nix
Date: Tue, 25 Dec 2018 20:35:24 +0000
Message-ID: <52865.patch.8d7b4bd5db50@nixpkgs.nixlore.dev>
In-Reply-To: <52865@nixpkgs.nixlore.dev>
References: <52865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52865/commits/8d7b4bd5db50b093c046d9f43c1497acebc6fd93
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: emmanuelrosa <emmanuelrosa@users.noreply.github.com>
---
 pkgs/applications/networking/browsers/luakit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
index 063e17cbfef9..f55d129df21f 100644
--- a/pkgs/applications/networking/browsers/luakit/default.nix
+++ b/pkgs/applications/networking/browsers/luakit/default.nix
@@ -27,7 +27,7 @@ in stdenv.mkDerivation rec {
     gst_all_1.gstreamer gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly
     gst_all_1.gst-libav
-    glib-networking
+    glib-networking # TLS support
   ];
 
   postPatch =
