From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox: remove comment with email address
Date: Mon, 27 Nov 2017 19:46:21 +0000
Message-ID: <32124.patch.3048d925de81@nixpkgs.nixlore.dev>
In-Reply-To: <32124@nixpkgs.nixlore.dev>
References: <32124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32124/commits/3048d925de817b2c4aeeed2f2fa61f9de9fa182e
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rambox/default.nix           | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
index 05e1d902dd7b..b6e9c9210251 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/default.nix
@@ -1,7 +1,4 @@
 { stdenv, newScope, makeWrapper, electron, xdg_utils, makeDesktopItem
-# These credentials are only for this derivation. If you want to get credentials
-# for another distribution, go to https://auth0.com. If you want to reuse the same
-# domain, drop a line at yegortimoshenko@gmail.com!
 , auth0ClientID ? "0spuNKfIGeLAQ_Iki9t3fGxbfJl3k8SU"
 , auth0Domain ? "nixpkgs.auth0.com" }:
 
