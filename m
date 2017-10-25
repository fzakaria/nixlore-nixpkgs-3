From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pypi2nix: 1.8.0 -> 1.8.1
Date: Wed, 25 Oct 2017 13:33:01 +0000
Message-ID: <30792.patch.e1969fc481ed@nixpkgs.nixlore.dev>
In-Reply-To: <30792@nixpkgs.nixlore.dev>
References: <30792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30792/commits/e1969fc481edd5f59be99c6e73c276cb3eb0ff3c
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pypi2nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pypi2nix/default.nix b/pkgs/development/tools/pypi2nix/default.nix
index e6c2467bc8a0..cf839072ee65 100644
--- a/pkgs/development/tools/pypi2nix/default.nix
+++ b/pkgs/development/tools/pypi2nix/default.nix
@@ -4,11 +4,11 @@
 
 let
 
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchurl {
     url = "https://github.com/garbas/pypi2nix/archive/v${version}.tar.gz";
-    sha256 = "133sjx8r1jdb5gi3caawa9m7v496jv4id2c3zqnx8hria22425za";
+    sha256 = "1ynqfm77a2icbqx2y7srgx8agzxqc7y171h9f36mabjh2ph0p02a";
   };
 
   click = fetchurl {
