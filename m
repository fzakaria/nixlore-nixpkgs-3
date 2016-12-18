From: "Balletie" <skip_meesie@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] light-locker: Conform meta.description to CONTRIBUTING
Date: Sun, 18 Dec 2016 17:31:33 +0000
Message-ID: <21263.patch.bf82db37d251@nixpkgs.nixlore.dev>
In-Reply-To: <21263@nixpkgs.nixlore.dev>
References: <21263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21263/commits/bf82db37d25101956ee52fd078f8e582ca2fbae7
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/light-locker/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/screensavers/light-locker/default.nix b/pkgs/misc/screensavers/light-locker/default.nix
index 17b0ef5e7d52..b13e9c7866c9 100644
--- a/pkgs/misc/screensavers/light-locker/default.nix
+++ b/pkgs/misc/screensavers/light-locker/default.nix
@@ -43,14 +43,15 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     homepage = https://github.com/the-cavalry/light-locker;
-    description = "Light-locker is a simple locker";
+    description = "A simple session-locker for LightDM";
     longDescription = ''
-      light-locker is a simple locker (forked from gnome-screensaver)
-      that aims to have simple, sane, secure defaults and be well
-      integrated with the desktop while not carrying any
-      desktop-specific dependencies. It relies on lightdm for locking
-      and unlocking your session via ConsoleKit/UPower or
-      logind/systemd.
+      A simple locker (forked from gnome-screensaver) that aims to
+      have simple, sane, secure defaults and be well integrated with
+      the desktop while not carrying any desktop-specific
+      dependencies.
+
+      It relies on LightDM for locking and unlocking your session via
+      ConsoleKit/UPower or logind/systemd.
     '';
     license = licenses.gpl2;
     maintainers = with maintainers; [ obadz ];
