From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/30] startkde: explain presence of entire script
Date: Thu, 15 Jan 2015 16:15:52 +0000
Message-ID: <5786.patch.95d23beb8d9c@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786/commits/95d23beb8d9cab7d7d407f1073993b803555a459
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.1/startkde/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/plasma-5.1/startkde/default.nix b/pkgs/desktops/plasma-5.1/startkde/default.nix
index 9f7f7f202743..6337769e1aa7 100644
--- a/pkgs/desktops/plasma-5.1/startkde/default.nix
+++ b/pkgs/desktops/plasma-5.1/startkde/default.nix
@@ -1,3 +1,7 @@
+# We provide our own version of the startkde script in its entirety, rather than
+# patching the version provided by kde-workspace, because it requires such
+# extensive patching.
+
 { stdenv, bash, dbus, gnused, gnugrep, kconfig, kinit, kservice, plasma-desktop
 , plasma-workspace, qt5, socat, xorg }:
 
