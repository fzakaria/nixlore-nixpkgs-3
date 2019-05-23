From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/80] Rename to intrustd
Date: Thu, 23 May 2019 20:55:20 +0000
Message-ID: <61972.patch.fe634d27d698@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/fe634d27d6988d78ade613786fa6082a2fde0254
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 7aedd0d7e1f8..30a42df23383 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -331,8 +331,8 @@
       zeronet = 304;
       lirc = 305;
       lidarr = 306;
-      kite = 307;
-      kiteuser = 308;
+      intrustd = 307;
+      intrustd-user = 308;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -624,8 +624,8 @@
       zeronet = 304;
       lirc = 305;
       lidarr = 306;
-      kite = 307;
-      kiteuser = 308;
+      intrustd = 307;
+      intrustd-user = 308;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
