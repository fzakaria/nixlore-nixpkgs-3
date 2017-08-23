From: "Steven Conaway" <steven.conaway@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Plex: 1.5.7.4016 -> 1.7.5.4035
Date: Wed, 23 Aug 2017 16:42:47 +0000
Message-ID: <28514.patch.d1f47fb5343d@nixpkgs.nixlore.dev>
In-Reply-To: <28514@nixpkgs.nixlore.dev>
References: <28514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28514/commits/d1f47fb5343d81cc55ff8b77e9f63996fa4866f8
X-GitHub-Login: SConaway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index a1d5ce4147f3..0e5cb3e697f5 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -6,9 +6,9 @@
 let
   plexPass = throw "Plex pass has been removed at upstream's request; please unset nixpkgs.config.plex.pass";
   plexpkg = if enablePlexPass then plexPass else {
-    version = "1.5.7.4016";
-    vsnHash = "25d94bad9";
-    sha256 = "0lc1shlyg7rvzfpjm9kww7rva33b3bip2bms64a4d5nb3lj4wilh";
+    version = "1.7.5.4035";
+    vsnHash = "313f93718";
+    sha256 = "89b8585e561046a8422d520ebcdae784f5dc3c895aac8d313c435cc6b58795b8";
   };
 
 in stdenv.mkDerivation rec {
