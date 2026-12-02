From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvisor: 20261207.4 -> 20261223.0
Date: Wed, 02 Dec 2026 07:11:56 +0000
Message-ID: <596457.patch.da1198b4d275@nixpkgs.nixlore.dev>
In-Reply-To: <596457@nixpkgs.nixlore.dev>
References: <596457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596457/commits/da1198b4d275f2a5097a2692caf8821e36526422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 8a92b984e5d7..f66fbe721922 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule {
   pname = "gvisor";
-  version = "20261207.4";
+  version = "20261223.0";
 
   # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
@@ -21,8 +21,8 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "google";
     repo = "gvisor";
-    rev = "dc9e2b7582b3cbebd6a7752c0adafb2d9cf0628d";
-    hash = "sha256-xOvAGagncBAEXZxTuHin8Dh8pknT8Q54DHKy6E45daY=";
+    rev = "7886481bdc2ad94ce8474c73dacf8bdac48a2c7e";
+    hash = "sha256-If+NhBFyeusebjfC5bjOCeUrWzqC+kisgeI9c0qlh9w=";
   };
 
   # Replace the placeholder with the actual path to ldconfig
