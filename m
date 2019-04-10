From: "Konstantin Nikiforov" <nikiforov.ks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] plex: 1.13.9.5456 -> 1.14.1.5488
Date: Wed, 10 Apr 2019 00:32:37 +0000
Message-ID: <59238.patch.b40c6b9a13ac@nixpkgs.nixlore.dev>
In-Reply-To: <59238@nixpkgs.nixlore.dev>
References: <59238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59238/commits/b40c6b9a13ac5aad818ab2bbd216269c5b6e5c35
X-GitHub-Login: melazyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 4e783f3a507e..cce1f5c6ab09 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -6,9 +6,9 @@
 let
   plexPass = throw "Plex pass has been removed at upstream's request; please unset nixpkgs.config.plex.pass";
   plexpkg = if enablePlexPass then plexPass else {
-    version = "1.13.9.5456";
-    vsnHash = "ecd600442";
-    sha256 = "6d1125d4e6eaa94a84f8c600230b867c2d0764644adbc959a96433b8fc210b61";
+    version = "1.14.1.5488";
+    vsnHash = "cc260c476";
+    sha256 = "8ee806f35ccedcecd0cab028bbe1f7e2ac7de24292b715978d3165c4712f5c40";
   };
 
 in stdenv.mkDerivation rec {
