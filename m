From: "Zero King" <l2dy@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-4_x: 4.4.6 -> 4.5.0
Date: Wed, 31 Aug 2016 02:34:37 +0000
Message-ID: <18138.patch.e8bd2fac2ec4@nixpkgs.nixlore.dev>
In-Reply-To: <18138@nixpkgs.nixlore.dev>
References: <18138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18138/commits/e8bd2fac2ec4739bfd75d0eee99b40c5b7c363c1
X-GitHub-Login: l2dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v4.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/nodejs/v4.nix b/pkgs/development/web/nodejs/v4.nix
index fa22f9d54c5c..809c46a92d33 100644
--- a/pkgs/development/web/nodejs/v4.nix
+++ b/pkgs/development/web/nodejs/v4.nix
@@ -4,9 +4,9 @@
 }@args:
 
 import ./nodejs.nix (args // rec {
-  version = "4.4.6";
+  version = "4.5.0";
   src = fetchurl {
-    url = "http://nodejs.org/dist/v${version}/node-v${version}.tar.xz";
-    sha256 = "0f6bbfbea525469c91932b1aac35e0810e6bcda96f1c720e42a433942ee66106";
+    url = "https://nodejs.org/dist/v${version}/node-v${version}.tar.xz";
+    sha256 = "126l7drvxzyifjnsw1kzi4r67i365s75c2c44122902nihvrvfcp";
   };
 })
