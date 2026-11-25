From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maltego: 4.14.0 -> 4.15.0
Date: Wed, 25 Nov 2026 12:58:02 +0000
Message-ID: <593054.patch.b7f9a9a16be0@nixpkgs.nixlore.dev>
In-Reply-To: <593054@nixpkgs.nixlore.dev>
References: <593054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593054/commits/b7f9a9a16be05184580c52cbbb5626061c661633
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maltego/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
index 6d2b7fdb8b97..83b41a844b7e 100644
--- a/pkgs/by-name/ma/maltego/package.nix
+++ b/pkgs/by-name/ma/maltego/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maltego";
-  version = "4.14.0";
+  version = "4.15.0";
 
   src = fetchzip {
     url = "https://downloads.maltego.com/maltego-v4/linux/Maltego.v${finalAttrs.version}.linux.zip";
-    hash = "sha256-Ydc16UaBayKKRW+8eYvLiu04jaVRj3sUKyjJ1zjJFko=";
+    hash = "sha256-7l/USUKUuvSwBkhA6TSARUrTOj0Pm6/XVtyXyQqfyig=";
   };
 
   postPatch = ''
