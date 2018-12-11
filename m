From: "David McKay" <rawkode@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Adhere to Styleguide
Date: Tue, 11 Dec 2018 11:55:52 +0000
Message-ID: <51865.patch.eb1e6bfde67d@nixpkgs.nixlore.dev>
In-Reply-To: <51865@nixpkgs.nixlore.dev>
References: <51865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51865/commits/eb1e6bfde67d66155f7b049e3327f196a7afa4bd
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/wavebox/default.nix      | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
index 130db52b43c8..b85e9d3d4cb8 100644
--- a/pkgs/applications/networking/instant-messengers/wavebox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
@@ -1,6 +1,7 @@
-{ alsaLib, autoPatchelfHook, fetchurl, gtk3, libnotify,
-  makeDesktopItem, makeWrapper, nss, stdenv, udev, xdg_utils,
-  xorg }:
+{ alsaLib, autoPatchelfHook, fetchurl, gtk3, libnotify
+, makeDesktopItem, makeWrapper, nss, stdenv, udev, xdg_utils
+, xorg
+}:
 
 with stdenv.lib;
 
