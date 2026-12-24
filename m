From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwq: 0.1.2 -> 0.2.0
Date: Thu, 24 Dec 2026 11:06:47 +0000
Message-ID: <606858.patch.c1752be7f011@nixpkgs.nixlore.dev>
In-Reply-To: <606858@nixpkgs.nixlore.dev>
References: <606858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606858/commits/c1752be7f011a68cae975714cdf087fc81ceed37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
index a205f5476481..192322bcf7dd 100644
--- a/pkgs/by-name/gw/gwq/package.nix
+++ b/pkgs/by-name/gw/gwq/package.nix
@@ -13,16 +13,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gwq";
-  version = "0.1.2";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "d-kuro";
     repo = "gwq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X1qkQUEhBqhMvdStN2YMj7nmqHWpO//y6afrBdAmVUI=";
+    hash = "sha256-d6wr8FvUDfJDE0wsM6bM7AG0KAz9XO5u3dFZYZMFwQ8=";
   };
 
-  vendorHash = "sha256-4K01Xf1EXl/NVX1loQ76l1bW8QglBAQdvlZSo7J4NPI=";
+  vendorHash = "sha256-vohsfS3P15c6RpBPvQQ7y8ulHa5QfBkd9rK7jEtIOis=";
 
   subPackages = [ "cmd/gwq" ];
 
