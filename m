From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! Add xandikos service
Date: Wed, 01 Nov 2017 16:22:39 +0000
Message-ID: <31096.patch.ae0a6270615d@nixpkgs.nixlore.dev>
In-Reply-To: <31096@nixpkgs.nixlore.dev>
References: <31096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31096/commits/ae0a6270615d4e7bfbae10f103b3b5087613a9f2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index de9a1429a45f..5e2eb3e022ca 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -308,7 +308,6 @@
       kanboard = 281;
       # pykms = 282; # DynamicUser = true
       kodi = 283;
-<<<<<<< HEAD
       restya-board = 284;
       mighttpd2 = 285;
       hass = 286;
@@ -642,9 +641,7 @@
       cockroachdb = 313;
       zoneminder = 314;
       paperless = 315;
-=======
-      xandikos = 284;
->>>>>>> Add xandikos service
+      xandikos = 316;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
