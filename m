From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Document how to get started with polybar
Date: Thu, 05 Dec 2019 19:38:37 +0000
Message-ID: <75057.patch.7f9c87cd1650@nixpkgs.nixlore.dev>
In-Reply-To: <75057@nixpkgs.nixlore.dev>
References: <75057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75057/commits/7f9c87cd16503d817cee96b97472d6c2020f842d
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polybar/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
index fcc6ead550a8..bf61b89f8c48 100644
--- a/pkgs/applications/misc/polybar/default.nix
+++ b/pkgs/applications/misc/polybar/default.nix
@@ -2,6 +2,12 @@
 , python3, stdenv, xcbproto, xcbutil, xcbutilcursor, xcbutilimage
 , xcbutilrenderutil, xcbutilwm, xcbutilxrm, makeWrapper
 
+# to get started with polybar you can copy the example configation
+# from /nix/store/<hash>-polybar-<version>/share/doc/config
+# to ~/.config/polybar/example and launch with 'polybar example'.
+# This default config requires the icon font 'siji' which can
+# be installed as documented on https://nixos.wiki/wiki/Fonts
+
 # optional packages-- override the variables ending in 'Support' to enable or
 # disable modules
 , alsaSupport   ? true,  alsaLib       ? null
