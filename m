From: "Tyler Mauthe" <me@tylermauthe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex: 1.13.9.5456 -> 1.14.0.5470
Date: Thu, 06 Dec 2018 05:31:41 +0000
Message-ID: <51608.patch.b269c6c4d8e2@nixpkgs.nixlore.dev>
In-Reply-To: <51608@nixpkgs.nixlore.dev>
References: <51608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51608/commits/b269c6c4d8e2361510c48bfc7ebdfa0267e5cd62
X-GitHub-Login: terraboops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 4e783f3a507e..9561af537e30 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -6,9 +6,9 @@
 let
   plexPass = throw "Plex pass has been removed at upstream's request; please unset nixpkgs.config.plex.pass";
   plexpkg = if enablePlexPass then plexPass else {
-    version = "1.13.9.5456";
-    vsnHash = "ecd600442";
-    sha256 = "6d1125d4e6eaa94a84f8c600230b867c2d0764644adbc959a96433b8fc210b61";
+    version = "1.14.0.5470";
+    vsnHash = "9d51fdfaa";
+    sha256 = "cf547d286c731e98b19b70954f2777653fe77c30c329faab260c460374984010";
   };
 
 in stdenv.mkDerivation rec {
