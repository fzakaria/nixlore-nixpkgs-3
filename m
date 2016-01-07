From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackagesNg.evil-mc: Fix license typo
Date: Thu, 07 Jan 2016 15:35:34 +0000
Message-ID: <12212.patch.b1873489987b@nixpkgs.nixlore.dev>
In-Reply-To: <12212@nixpkgs.nixlore.dev>
References: <12212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12212/commits/b1873489987ba64c1e4389d0c61917c78e280635
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license attribute `gpl3plus` is wrong and should be `gpl3Plus` instead.
This fixes all recent travis errors.

The typo was introduced in d3de3db07769c5a6c6d57db7e86b128a494e645e.
---
 pkgs/top-level/emacs-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 26c85f0fffa2..3eff50bd4e0b 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -605,7 +605,7 @@ let
     packageRequires = [ evil ];
     meta = {
       description = "Multiple cursors implementation for evil-mode";
-      license = gpl3plus;
+      license = gpl3Plus;
     };
   };
 
