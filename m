From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/60] mate: remove mate-icon-theme-faenza from mate packages
Date: Sun, 21 Apr 2019 15:48:52 +0000
Message-ID: <59966.patch.4c49b03ffd9e@nixpkgs.nixlore.dev>
In-Reply-To: <59966@nixpkgs.nixlore.dev>
References: <59966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59966/commits/4c49b03ffd9ed4ef611b0c827eec447c13c8d299
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not part of mate packages anymore and has been archived to
https://github.com/mate-desktop-legacy-archive/mate-icon-theme-faenza
---
 pkgs/desktops/mate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 7441a8f73ae7..461073600c8b 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -75,7 +75,6 @@ let
       mate-applets
       mate-backgrounds
       mate-calc
-      mate-icon-theme-faenza
       mate-indicator-applet
       mate-media
       mate-netbook
