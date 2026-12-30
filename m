From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xtensor: 0.27.2 -> 0.28.0
Date: Wed, 30 Dec 2026 18:08:47 +0000
Message-ID: <609519.patch.c6bc75b8b3f1@nixpkgs.nixlore.dev>
In-Reply-To: <609519@nixpkgs.nixlore.dev>
References: <609519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609519/commits/c6bc75b8b3f13436b76daa68a585ea00b0f828d0
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtensor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xtensor/package.nix b/pkgs/by-name/xt/xtensor/package.nix
index 4216778aaa38..206333eca164 100644
--- a/pkgs/by-name/xt/xtensor/package.nix
+++ b/pkgs/by-name/xt/xtensor/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xtensor";
-  version = "0.27.2";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "xtensor-stack";
     repo = "xtensor";
     tag = finalAttrs.version;
-    hash = "sha256-W8W1PX+A4i3BOCqmX/k7dY+/YPmzw6wu6C+4l7x2LkE=";
+    hash = "sha256-xbYez3e7E9YbOFHmox+jYur3KjUf4Ape+DxZ4yrFiKo=";
   };
 
   nativeBuildInputs = [
