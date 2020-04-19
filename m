From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Adjust wording of description to previous change
Date: Sun, 19 Apr 2020 20:28:41 +0000
Message-ID: <85581.patch.ee0fd39f2033@nixpkgs.nixlore.dev>
In-Reply-To: <85581@nixpkgs.nixlore.dev>
References: <85581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85581/commits/ee0fd39f2033a404c11a8974fba939ad21f3b654
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/npm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/npm.nix b/nixos/modules/programs/npm.nix
index 84477b40fbaf..044e220dcb9e 100644
--- a/nixos/modules/programs/npm.nix
+++ b/nixos/modules/programs/npm.nix
@@ -15,7 +15,7 @@ in
 
       package = mkOption {
         type = types.package;
-        description = "The npm package version / flavor to use";
+        description = "The nodejs package version / flavor to use";
         default = pkgs.nodejs;
         example = literalExample "pkgs.nodePackages_13_x";
       };
