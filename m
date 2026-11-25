From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nova: 3.12.3 -> 3.12.5
Date: Wed, 25 Nov 2026 19:54:00 +0000
Message-ID: <593254.patch.a72e4ea9ac04@nixpkgs.nixlore.dev>
In-Reply-To: <593254@nixpkgs.nixlore.dev>
References: <593254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593254/commits/a72e4ea9ac0439eac774dd7b830ed7e645931c20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nova/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nova/package.nix b/pkgs/by-name/no/nova/package.nix
index d555462aa2bf..224a0ec07d36 100644
--- a/pkgs/by-name/no/nova/package.nix
+++ b/pkgs/by-name/no/nova/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nova";
-  version = "3.12.3";
+  version = "3.12.5";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "nova";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-O6gubKO6wVh7t9NYpJgX7oB2QTfZDGoUs9OOi8/G0vc=";
+    hash = "sha256-lJcv7QU63Za9Ytyp1PKoMIiIhf9n7/APnkXO/6VGK7Y=";
   };
 
-  vendorHash = "sha256-cTs8PLIYGJLiV5uSqZRLfYXX0o85CSzVAGqqxn5e7Vc=";
+  vendorHash = "sha256-3SsDCMpiXnkP1HYVUjCvQZGV4oGZn5MhnNs12QxYxmM=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
