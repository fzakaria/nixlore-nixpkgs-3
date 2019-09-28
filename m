From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Fix typo
Date: Sat, 28 Sep 2019 12:27:19 +0000
Message-ID: <69834.patch.94bccb2093f5@nixpkgs.nixlore.dev>
In-Reply-To: <69834@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834/commits/94bccb2093f5ea78f84b176f1708c32a48be60f6
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/extensions/drop-down-terminal/fix_gjs.patch         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch
index 1cad42401db8..9c2ae2078ba6 100644
--- a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch
+++ b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch
@@ -4,7 +4,7 @@
  
  // Author: Stéphane Démurget <stephane.demurget@free.fr>
  
-+imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/lib/girepository-1.0')
++imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/girepository-1.0')
 +
  const Lang = imports.lang;
  const Gettext = imports.gettext.domain("drop-down-terminal");
