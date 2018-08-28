From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Plex: 1.13.5.5291 -> 1.13.6.5339
Date: Tue, 28 Aug 2018 11:27:11 +0000
Message-ID: <45701.patch.f14ecc1f9cc7@nixpkgs.nixlore.dev>
In-Reply-To: <45701@nixpkgs.nixlore.dev>
References: <45701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45701/commits/f14ecc1f9cc747358c1d7f249c779d5d69eec21b
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 88a8d0e87071..0caca106153a 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -6,9 +6,9 @@
 let
   plexPass = throw "Plex pass has been removed at upstream's request; please unset nixpkgs.config.plex.pass";
   plexpkg = if enablePlexPass then plexPass else {
-    version = "1.13.5.5291";
-    vsnHash = "6fa5e50a8";
-    sha256 = "1h0r7hxxw5jf2dn8w4cnj71dm873y2j0l87rg8pf0r3cyx6rhxnx";
+    version = "1.13.6.5339";
+    vsnHash = "115f087d6";
+    sha256 = "1pnrj22lxgczj87g1i285hhzn5wypvyk4yabwcml5i3vki016sdz";
   };
 
 in stdenv.mkDerivation rec {
