From: "Marti Serra" <marti.serra.coscollano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] modified modules/misc/ids.nix gui and uid of mldonkey from 194 to 195 to avuid conflict with sabnzdb
Date: Sun, 03 May 2015 13:27:47 +0000
Message-ID: <7674.patch.3846c8975852@nixpkgs.nixlore.dev>
In-Reply-To: <7674@nixpkgs.nixlore.dev>
References: <7674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7674/commits/3846c89758520f65a0023c11c61b1c0cf05ab739
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 0e90a11315ac..9fb2a575d77d 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -217,7 +217,7 @@
       lambdabot = 191;
       asterisk = 192;
       plex = 193;
-      mldonkey = 194;
+      mldonkey = 195;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -412,7 +412,8 @@
       lambdabot = 191;
       #asterisk = 192; # unused
       plex = 193;
-      mldonkey = 194;
+
+      mldonkey = 195;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
