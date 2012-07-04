From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] chromium: Remove obsolete source.nix.
Date: Wed, 04 Jul 2012 14:21:29 +0000
Message-ID: <36.patch.950c73271ae3@nixpkgs.nixlore.dev>
In-Reply-To: <36@nixpkgs.nixlore.dev>
References: <36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36/commits/950c73271ae35d4211f4f64d834c059f941084b7
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already promised, the old single-channel source.nix is now obsolete as we're
using Omahaproxy now and the build of the stable version finishes successful and
the browser runs fine.
---
 pkgs/applications/networking/browsers/chromium/source.nix | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/chromium/source.nix

diff --git a/pkgs/applications/networking/browsers/chromium/source.nix b/pkgs/applications/networking/browsers/chromium/source.nix
deleted file mode 100644
index 2dc94ea29436..000000000000
--- a/pkgs/applications/networking/browsers/chromium/source.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  version = "21.0.1179.1";
-  url = "http://commondatastorage.googleapis.com/chromium-browser-official/chromium-21.0.1179.1.tar.bz2";
-  sha256 = "1ynm1dv8nwjg6a0absid1g3r62y0mpb74pmal8g9nmqb92rlkdnc";
-}
