From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drupal: add meta maintainer info
Date: Mon, 28 Dec 2026 00:07:03 +0000
Message-ID: <608281.patch.b9b5978a369a@nixpkgs.nixlore.dev>
In-Reply-To: <608281@nixpkgs.nixlore.dev>
References: <608281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608281/commits/b9b5978a369a0e830c34d5ae48fc1cf115cf3e5f
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/drupal.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index 531e5be0f26d..d69f53c07241 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -734,4 +734,6 @@ in
     })
 
   ]);
+
+  meta.maintainers = with lib.maintainers; [ OulipianSummer ];
 }
