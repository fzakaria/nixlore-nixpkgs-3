From: "Koki Yasuno" <lattfein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimageTools: add at-spi2-core to multiPkgs
Date: Mon, 16 Sep 2019 00:44:37 +0000
Message-ID: <68873.patch.968f357f9ace@nixpkgs.nixlore.dev>
In-Reply-To: <68873@nixpkgs.nixlore.dev>
References: <68873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68873/commits/968f357f9acee995bfe9c850e6baf085b26eb6b9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 1f84403c10fc..9e55d1172cb4 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -189,6 +189,7 @@ rec {
       # libraries not on the upstream include list, but nevertheless expected
       # by at least one appimage
       libtool.lib # for Synfigstudio
+      at-spi2-core
     ];
   };
 }
