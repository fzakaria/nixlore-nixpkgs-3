From: "Matthew Daiter" <matthew@nomoko.camera>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stanchion: added default
Date: Mon, 21 Nov 2016 11:36:03 +0000
Message-ID: <20600.patch.c51847e121d0@nixpkgs.nixlore.dev>
In-Reply-To: <20600@nixpkgs.nixlore.dev>
References: <20600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20600/commits/c51847e121d0c6ffbf1ca0b8563032e5843b1882
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/stanchion.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/stanchion.nix b/nixos/modules/services/databases/stanchion.nix
index f44434f8ed5a..f2dbb78b5c4b 100644
--- a/nixos/modules/services/databases/stanchion.nix
+++ b/nixos/modules/services/databases/stanchion.nix
@@ -20,6 +20,7 @@ in
 
       package = mkOption {
         type = types.package;
+        default = pkgs.stanchion;
         defaultText = "pkgs.stanchion";
         example = literalExample "pkgs.stanchion";
         description = ''
