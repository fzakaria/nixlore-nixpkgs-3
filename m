From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex: 0.9.15.3.1663 -> 0.9.15.3.1674
Date: Wed, 17 Feb 2016 22:46:32 +0000
Message-ID: <13081.patch.454be2f4d74b@nixpkgs.nixlore.dev>
In-Reply-To: <13081@nixpkgs.nixlore.dev>
References: <13081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13081/commits/454be2f4d74b711a04c7dd46e879992611cd2b0e
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index d1c77045c8a9..29a1b2d47da1 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -9,9 +9,9 @@ let
     vsnHash = "e4df231";
     sha256 = "1l6kw5dkqam1fyihp02p4slxq3yy232dqp0m5dcg1vi146s911dh";
   } else {
-    version = "0.9.15.2.1663";
-    vsnHash = "7efd046";
-    sha256 = "1kzr826khn0n69mr2kbr5hxcb56mj12fryhwr95r3132gj02aqph";
+    version = "0.9.15.3.1674";
+    vsnHash = "f46e7e6";
+    sha256 = "086njnjcmknmbn90mmvf60ls7q73g2m955yk621jjdngs4ybvm19";
   };
 
 in stdenv.mkDerivation rec {
