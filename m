From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove happy-river
Date: Thu, 24 Dec 2026 05:37:22 +0000
Message-ID: <606785.patch.f823dfede46a@nixpkgs.nixlore.dev>
In-Reply-To: <606785@nixpkgs.nixlore.dev>
References: <606785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606785/commits/f823dfede46a05b2a6dc72098fc155f6142d7c10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8095fcd76329d5139fb815a723ea4dd27b9a064f)
---
 maintainers/maintainer-list.nix              | 6 ------
 nixos/modules/services/web-apps/mastodon.nix | 1 -
 pkgs/by-name/ma/mastodon/package.nix         | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23a416c95248..08ce02a76590 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11410,12 +11410,6 @@
     githubId = 9850776;
     name = "Hans-Jörg Schurr";
   };
-  happy-river = {
-    email = "happyriver93@runbox.com";
-    github = "happy-river";
-    githubId = 54728477;
-    name = "Happy River";
-  };
   happyalu = {
     email = "alok@parlikar.com";
     github = "happyalu";
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 88a3ff0faf6b..1d43c2c9ab55 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -1155,7 +1155,6 @@ in
   );
 
   meta.maintainers = with lib.maintainers; [
-    happy-river
     erictapen
   ];
 
diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
index ba815c9991bd..340deea37f9b 100644
--- a/pkgs/by-name/ma/mastodon/package.nix
+++ b/pkgs/by-name/ma/mastodon/package.nix
@@ -190,7 +190,6 @@ stdenv.mkDerivation rec {
       "aarch64-linux"
     ];
     maintainers = with lib.maintainers; [
-      happy-river
       erictapen
       izorkin
     ];
