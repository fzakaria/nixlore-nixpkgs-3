From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dysnomia: explain what dysnomia is.
Date: Sun, 15 Mar 2020 01:30:47 +0000
Message-ID: <82623.patch.58097ab6e2ff@nixpkgs.nixlore.dev>
In-Reply-To: <82623@nixpkgs.nixlore.dev>
References: <82623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82623/commits/58097ab6e2ffbf969cc8e0c3cb70478c389d5342
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this module appears in the NixOS options list
with no explanation of what it is. Multiple programs called
dysnomia exist, so this is an attempt to clarify which one
this is meant to be.

Signed-off-by: David Anderson <dave@natulte.net>
---
 nixos/modules/services/misc/dysnomia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
index 33a6fb152641..ead241c40080 100644
--- a/nixos/modules/services/misc/dysnomia.nix
+++ b/nixos/modules/services/misc/dysnomia.nix
@@ -74,7 +74,7 @@ in
       enable = mkOption {
         type = types.bool;
         default = false;
-        description = "Whether to enable Dysnomia";
+        description = "Whether to enable Dysnomia, a tool for managing mutable components, primarily in combination with Disnix";
       };
 
       enableAuthentication = mkOption {
