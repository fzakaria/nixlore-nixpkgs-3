From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! nemu: init at 2.6.0
Date: Sat, 07 Mar 2020 18:42:00 +0000
Message-ID: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
In-Reply-To: <82004@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004/commits/302773e58051c2d00e59293b31e2ccf0f5e92783
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
index da6c6a5d794e..4e2e3d72e8fb 100644
--- a/pkgs/applications/misc/nemu/default.nix
+++ b/pkgs/applications/misc/nemu/default.nix
@@ -3,7 +3,7 @@
 , pkg-config
 , gettext
 , libpthreadstubs
-, libudev
+, udev
 , libusb1
 , ncurses
 , qemu
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     gettext
     libarchive
     libpthreadstubs
-    libudev
+    udev
     libusb1
     libxml2
     ncurses
