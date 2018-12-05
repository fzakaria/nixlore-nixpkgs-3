From: "Trolli Schmittlauch" <t.schmittlauch@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dino: bump to latest upstream master (2018-11-29)
Date: Wed, 05 Dec 2018 09:24:40 +0000
Message-ID: <51558.patch.f7965c7e93bd@nixpkgs.nixlore.dev>
In-Reply-To: <51558@nixpkgs.nixlore.dev>
References: <51558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51558/commits/f7965c7e93bd5fc938e3f1a511d031ba2eea00d2
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing dino on release-18.09 for several days now, but at a
newer commit than packaged in nixpkgs-master.
Thus this updates dino again, to be backported to release-18.09

(cherry picked from commit 2c762323703bbe2e7113560b3aec4bca8ad243a8)
---
 .../networking/instant-messengers/dino/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 3682097e302f..bd5e039dc5ed 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -13,13 +13,13 @@
  }:
 
 stdenv.mkDerivation rec {
-  name = "dino-unstable-2018-07-08";
+  name = "dino-unstable-2018-11-29";
 
   src = fetchFromGitHub {
     owner = "dino";
     repo = "dino";
-    rev = "df8b5fcb722c4a33ed18cbbaafecb206f127b849";
-    sha256 = "1r7h9pxix0sylnwab7a8lir9h5yssk98128x2bzva77id9id33vi";
+    rev = "680d28360c781ff29e810821801cfaba0493c526";
+    sha256 = "1w08xc842p2nggdxf0dwqw8izhwsrqah10w3s0v1i7dp33yhycln";
     fetchSubmodules = true;
   };
 
