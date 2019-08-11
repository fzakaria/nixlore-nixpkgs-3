From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix the indentation
Date: Sun, 11 Aug 2019 14:21:31 +0000
Message-ID: <66480.patch.62f7711e2971@nixpkgs.nixlore.dev>
In-Reply-To: <66480@nixpkgs.nixlore.dev>
References: <66480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66480/commits/62f7711e29713c4dceeb00a956363ebdb01e20ec
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Alexey Shmalko <rasen.dubi@gmail.com>
---
 nixos/modules/programs/fuse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fuse.nix b/nixos/modules/programs/fuse.nix
index d3b644024e00..c15896efbb51 100644
--- a/nixos/modules/programs/fuse.nix
+++ b/nixos/modules/programs/fuse.nix
@@ -22,7 +22,7 @@ in {
       type = types.bool;
       default = false;
       description = ''
-	Allow non-root users to specify the allow_other or allow_root mount
+        Allow non-root users to specify the allow_other or allow_root mount
         options, see mount.fuse3(8).
       '';
     };
