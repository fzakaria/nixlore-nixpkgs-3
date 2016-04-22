From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex: plexpass: 0.9.16.4.1911 -> 0.9.16.5.1966
Date: Fri, 22 Apr 2016 02:12:48 +0000
Message-ID: <14880.patch.f3fd0dcd90df@nixpkgs.nixlore.dev>
In-Reply-To: <14880@nixpkgs.nixlore.dev>
References: <14880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14880/commits/f3fd0dcd90dfe9738627be31a9f1e64717545b53
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 22a5c852e15d..50fc85d48b39 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -5,9 +5,9 @@
 
 let
   plexpkg = if enablePlexPass then {
-    version = "0.9.16.4.1911";
-    vsnHash = "ee6e505";
-    sha256 = "0lq0lcynmc09d0whynb0x2zgd39dp7z7k86ndgm2clay3zbzqpfd";
+    version = "0.9.16.5.1966";
+    vsnHash = "81a3bf0";
+    sha256 = "1sgdd3r067j9ysfp90wjx6zi01s00wzgzs27l8xdlsbnvjr8zmf8";
   } else {
     version = "0.9.16.4.1911";
     vsnHash = "ee6e505";
