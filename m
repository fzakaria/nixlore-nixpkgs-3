From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] lutris-unwrapped: remove libstrangle
Date: Sun, 20 Dec 2026 20:18:37 +0000
Message-ID: <605185.patch.d9475f3f6bca@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/d9475f3f6bcacd364472d34db4fe08a0b72f8573
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lutris-unwrapped/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
index 07be3e770ddb..96050421fbc1 100644
--- a/pkgs/by-name/lu/lutris-unwrapped/package.nix
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -30,7 +30,6 @@
   p7zip,
   xgamma,
   gettext,
-  libstrangle,
   fluidsynth,
   xorg-server,
   xkbcomp,
@@ -52,7 +51,6 @@ let
     pulseaudio
     p7zip
     xgamma
-    libstrangle
     fluidsynth
     xorg-server
     setxkbmap
