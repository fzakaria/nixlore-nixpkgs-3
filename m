From: "Marti Serra" <marti.serra.coscollano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] removed empty line stupidly added by myself in modules/misc/ids.nix
Date: Sun, 03 May 2015 13:27:49 +0000
Message-ID: <7674.patch.a637eb1e1a1f@nixpkgs.nixlore.dev>
In-Reply-To: <7674@nixpkgs.nixlore.dev>
References: <7674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7674/commits/a637eb1e1a1fe4a1cf948b82e25de0ae6d4de18c
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index a8e643493eb4..338242fdaeb8 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -413,7 +413,6 @@
       #asterisk = 192; # unused
       plex = 193;
       sabnzbd = 194;
-
       mldonkey = 195;
 
       # When adding a gid, make sure it doesn't match an existing
