From: "Mike Cooper" <mythmon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-bin: add curl dependency for crash reporter
Date: Wed, 14 Sep 2016 17:21:14 +0000
Message-ID: <18596.patch.c71a3d068d67@nixpkgs.nixlore.dev>
In-Reply-To: <18596@nixpkgs.nixlore.dev>
References: <18596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18596/commits/c71a3d068d674c62d5c08439ef65338d33cdfa4f
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox-bin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index d782f4a7b536..410e1a42fbd6 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -2,6 +2,7 @@
 , alsaLib
 , atk
 , cairo
+, curl
 , cups
 , dbus_glib
 , dbus_libs
@@ -75,6 +76,7 @@ stdenv.mkDerivation {
       alsaLib
       atk
       cairo
+      curl
       cups
       dbus_glib
       dbus_libs
