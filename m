From: "Liam Dawson" <liam@ldaws.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex: 1.14.0.5470 -> 1.14.1.5488
Date: Thu, 20 Dec 2018 23:36:21 +0000
Message-ID: <52600.patch.19a297c099bf@nixpkgs.nixlore.dev>
In-Reply-To: <52600@nixpkgs.nixlore.dev>
References: <52600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52600/commits/19a297c099bffc4db9004b1b4593c1a1d115bbe8
X-GitHub-Login: liamdawson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 9561af537e30..cce1f5c6ab09 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -6,9 +6,9 @@
 let
   plexPass = throw "Plex pass has been removed at upstream's request; please unset nixpkgs.config.plex.pass";
   plexpkg = if enablePlexPass then plexPass else {
-    version = "1.14.0.5470";
-    vsnHash = "9d51fdfaa";
-    sha256 = "cf547d286c731e98b19b70954f2777653fe77c30c329faab260c460374984010";
+    version = "1.14.1.5488";
+    vsnHash = "cc260c476";
+    sha256 = "8ee806f35ccedcecd0cab028bbe1f7e2ac7de24292b715978d3165c4712f5c40";
   };
 
 in stdenv.mkDerivation rec {
