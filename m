From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drupal: add maintainer
Date: Mon, 28 Dec 2026 00:07:03 +0000
Message-ID: <608281.patch.160f25823231@nixpkgs.nixlore.dev>
In-Reply-To: <608281@nixpkgs.nixlore.dev>
References: <608281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608281/commits/160f25823231e2605b9775afa82c8f4e358d9e73
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised I've not added myself as a maintainer to this module since building it, so I'm using the meta information to do so. This should make it easier for anyone who needs support or wants to contact me regarding this module.
---
 nixos/modules/services/web-apps/drupal.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index 531e5be0f26d..df8043f1144a 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -734,4 +734,6 @@ in
     })
 
   ]);
+  
+  meta.maintainers = with lib.maintainers; [ OulipianSummer ];
 }
