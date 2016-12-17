From: "Nicolas B. Pierron" <nicolas.b.pierron@nbp.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Fix typo, lib.listOf --> types.listOf
Date: Sat, 17 Dec 2016 19:42:37 +0000
Message-ID: <21243.patch.17efce473183@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243/commits/17efce47318387ecdf6953db1581cdda2a2f603c
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixpkgs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index f13f3e41df7c..7451888484f7 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -74,7 +74,7 @@ in
             };
           ) ]
         '';
-      type = lib.listOf overlayType;
+      type = types.listOf overlayType;
       description = ''
         List of overlays to use with the Nix Packages collection.
         (For details, see the Nixpkgs documentation.)  It allows
