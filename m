From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/95] nodejs-4_x: 4.4.4 -> 4.4.6
Date: Tue, 28 Jun 2016 05:56:41 +0000
Message-ID: <16567.patch.bfcc4dd5c90d@nixpkgs.nixlore.dev>
In-Reply-To: <16567@nixpkgs.nixlore.dev>
References: <16567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16567/commits/bfcc4dd5c90daf7238653527dcf4d4f09ea0d549
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v4.nix b/pkgs/development/web/nodejs/v4.nix
index f8b8830a6fc0..fa22f9d54c5c 100644
--- a/pkgs/development/web/nodejs/v4.nix
+++ b/pkgs/development/web/nodejs/v4.nix
@@ -4,9 +4,9 @@
 }@args:
 
 import ./nodejs.nix (args // rec {
-  version = "4.4.4";
+  version = "4.4.6";
   src = fetchurl {
     url = "http://nodejs.org/dist/v${version}/node-v${version}.tar.xz";
-    sha256 = "055i4wcc5sfqv7ksdxwbxpy4v1qc16lkzgbyhx46cnhl072fv71c";
+    sha256 = "0f6bbfbea525469c91932b1aac35e0810e6bcda96f1c720e42a433942ee66106";
   };
 })
