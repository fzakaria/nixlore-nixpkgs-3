From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/services/admin/oxidized.nix
Date: Sat, 20 Apr 2019 01:47:24 +0000
Message-ID: <59911.patch.fdf15dcecba0@nixpkgs.nixlore.dev>
In-Reply-To: <59911@nixpkgs.nixlore.dev>
References: <59911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59911/commits/fdf15dcecba01ab4d0b28572646fa2a657dfb744
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: aanderse <aaron@fosslib.net>
---
 nixos/modules/services/admin/oxidized.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
index 4b59d8eb5177..687cdfb5ba57 100644
--- a/nixos/modules/services/admin/oxidized.nix
+++ b/nixos/modules/services/admin/oxidized.nix
@@ -7,7 +7,7 @@ let
 in
 {
   options.services.oxidized = {
-    enable = mkEnableOption "the oxidized configuation backup service";
+    enable = mkEnableOption "the oxidized configuration backup service";
 
     user = mkOption {
       type = types.str;
