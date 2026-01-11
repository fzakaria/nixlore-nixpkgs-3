From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] lutris-unwrapped: remove libstrangle
Date: Sun, 11 Jan 2026 05:18:56 +0000
Message-ID: <478929.patch.d5466b8bb5fe@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/d5466b8bb5fe27ea8155d08b485d2a6d0ab4fef3
X-GitHub-Login: DeimElias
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
