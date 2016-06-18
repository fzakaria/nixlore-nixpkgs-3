From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-6_x: 6.2.0 -> 6.2.2
Date: Sat, 18 Jun 2016 17:35:05 +0000
Message-ID: <16314.patch.1d6cb3a11908@nixpkgs.nixlore.dev>
In-Reply-To: <16314@nixpkgs.nixlore.dev>
References: <16314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16314/commits/1d6cb3a11908924a4e7496d2b5f48836867682aa
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v6.nix b/pkgs/development/web/nodejs/v6.nix
index 9ed1db66dde9..43a39451f9b1 100644
--- a/pkgs/development/web/nodejs/v6.nix
+++ b/pkgs/development/web/nodejs/v6.nix
@@ -4,9 +4,9 @@
 }@args:
 
 import ./nodejs.nix (args // rec {
-  version = "6.2.0";
+  version = "6.2.2";
   src = fetchurl {
     url = "https://nodejs.org/download/release/v${version}/node-v${version}.tar.xz";
-    sha256 = "14p4ah9gsgifj25g2akp7kyqhnqvq726n74h4rfj7wnidxhgwcw6";
+    sha256 = "2dfeeddba750b52a528b38a1c31e35c1fb40b19cf28fbf430c3c8c7a6517005a";
   };
 })
