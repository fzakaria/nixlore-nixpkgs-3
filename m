From: "Koki Yasuno" <lattfein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimageTools: add at-spi2-core to multiPkgs
Date: Thu, 07 Nov 2019 12:57:33 +0000
Message-ID: <72977.patch.cc526906d249@nixpkgs.nixlore.dev>
In-Reply-To: <72977@nixpkgs.nixlore.dev>
References: <72977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72977/commits/cc526906d2499cab10cae85b4d642aa08cdc18f7
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 968f357f9acee995bfe9c850e6baf085b26eb6b9)
---
 pkgs/build-support/appimage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index b4906d72f19a..7e2b2b347d90 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -190,6 +190,7 @@ rec {
       # libraries not on the upstream include list, but nevertheless expected
       # by at least one appimage
       libtool.lib # for Synfigstudio
+      at-spi2-core
     ];
   };
 }
