From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plexpass: 0.9.15.4.1679 -> 0.9.15.5.1712
Date: Tue, 23 Feb 2016 04:24:14 +0000
Message-ID: <13386.patch.f0061cb03997@nixpkgs.nixlore.dev>
In-Reply-To: <13386@nixpkgs.nixlore.dev>
References: <13386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13386/commits/f0061cb03997efbc84da787fd5d0b488c9d2a53a
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 29a1b2d47da1..aa27f6dd5324 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -5,9 +5,9 @@
 
 let
   plexpkg = if enablePlexPass then {
-    version = "0.9.15.4.1679";
-    vsnHash = "e4df231";
-    sha256 = "1l6kw5dkqam1fyihp02p4slxq3yy232dqp0m5dcg1vi146s911dh";
+    version = "0.9.15.5.1712";
+    vsnHash = "ba5070a";
+    sha256 = "0nwcjlfbs8dacp6wzmga75hkx16ngyaqrmdhcx8vqvgwm8l31rxs";
   } else {
     version = "0.9.15.3.1674";
     vsnHash = "f46e7e6";
