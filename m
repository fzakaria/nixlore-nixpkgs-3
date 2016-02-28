From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex: 0.9.15.3.1674 -> 0.9.15.6.1714
Date: Sun, 28 Feb 2016 22:32:11 +0000
Message-ID: <13558.patch.f91f3a4c5a76@nixpkgs.nixlore.dev>
In-Reply-To: <13558@nixpkgs.nixlore.dev>
References: <13558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13558/commits/f91f3a4c5a7672ead2d9a414acb1415a8bfb8260
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 27cca6653b96..799fea0fe508 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -9,9 +9,9 @@ let
     vsnHash = "7be11e1";
     sha256 = "1kyk41qnbm8w5bvnisp3d99cf0r72wvlggfi9h4np7sq4p8ksa0g";
   } else {
-    version = "0.9.15.3.1674";
-    vsnHash = "f46e7e6";
-    sha256 = "086njnjcmknmbn90mmvf60ls7q73g2m955yk621jjdngs4ybvm19";
+    version = "0.9.15.6.1714";
+    vsnHash = "7be11e1";
+    sha256 = "1kyk41qnbm8w5bvnisp3d99cf0r72wvlggfi9h4np7sq4p8ksa0g";
   };
 
 in stdenv.mkDerivation rec {
