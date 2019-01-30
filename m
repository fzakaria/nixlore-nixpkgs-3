From: "steve-chavez" <stevechavezast@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Shorten mkEnableOption description
Date: Wed, 30 Jan 2019 01:51:22 +0000
Message-ID: <54913.patch.c3056f5962f5@nixpkgs.nixlore.dev>
In-Reply-To: <54913@nixpkgs.nixlore.dev>
References: <54913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54913/commits/c3056f5962f52beff64e0128328187617ba921db
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/greenclip.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/greenclip.nix b/nixos/modules/services/misc/greenclip.nix
index 21d8365697a0..9152a782d7f0 100644
--- a/nixos/modules/services/misc/greenclip.nix
+++ b/nixos/modules/services/misc/greenclip.nix
@@ -7,7 +7,7 @@ let
 in {
 
   options.services.greenclip = {
-    enable = mkEnableOption "Whether to enable the greenclip daemon that will listen to selections";
+    enable = mkEnableOption "Greenclip daemon";
 
     package = mkOption {
       type = types.package;
