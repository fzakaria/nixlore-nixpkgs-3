From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] plasma-hud:shorter callPackage
Date: Sun, 24 Nov 2019 23:01:54 +0000
Message-ID: <74085.patch.245bbd0747a9@nixpkgs.nixlore.dev>
In-Reply-To: <74085@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085/commits/245bbd0747a9d64c7b1efa1317fa21c1ebb6b436
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ad623c2195e..0aee67f22636 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13537,7 +13537,7 @@ in
 
   pyotherside = libsForQt5.callPackage ../development/libraries/pyotherside {};
 
-  plasma-hud = callPackage ../misc/plasma-hud/default.nix { };
+  plasma-hud = callPackage ../misc/plasma-hud { };
 
   re2 = callPackage ../development/libraries/re2 { };
 
