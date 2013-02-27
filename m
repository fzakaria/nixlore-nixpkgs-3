From: "Sergey Mironov" <ierton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/75] zathura: set myself as a maintainer
Date: Wed, 27 Feb 2013 22:52:11 +0000
Message-ID: <343.patch.b3aedee5a57a@nixpkgs.nixlore.dev>
In-Reply-To: <343@nixpkgs.nixlore.dev>
References: <343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343/commits/b3aedee5a57ac9657c2c7fab98ee82816039e010
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
index 5ed445b6984d..cd1edba98524 100644
--- a/pkgs/applications/misc/zathura/default.nix
+++ b/pkgs/applications/misc/zathura/default.nix
@@ -35,6 +35,7 @@ rec {
         as well as an easy usage that mainly focuses on keyboard interaction.
       '';
       license = "free";
+      maintainers = [stdenv.lib.maintainers.smironov];
     };
   };
 }
