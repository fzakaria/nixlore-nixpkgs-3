From: "Thomas Levine" <_@thomaslevine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trackpoint: fix typo in configuration description
Date: Mon, 11 Jan 2016 02:09:40 +0000
Message-ID: <12315.patch.2d6ebc9189ec@nixpkgs.nixlore.dev>
In-Reply-To: <12315@nixpkgs.nixlore.dev>
References: <12315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12315/commits/2d6ebc9189ec0efc54ca97eae8a38f44c1bc9699
X-GitHub-Login: tlevine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed a typo in the description for hardware.trackpoint.speed.
---
 nixos/modules/tasks/trackpoint.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
index bd340869d69f..32e69dd2bf58 100644
--- a/nixos/modules/tasks/trackpoint.nix
+++ b/nixos/modules/tasks/trackpoint.nix
@@ -32,7 +32,7 @@ with lib;
         example = 255;
         type = types.int;
         description = ''
-          Configure the trackpoint sensitivity. By default, the kernel
+          Configure the trackpoint speed. By default, the kernel
           configures 97.
         '';
       };
