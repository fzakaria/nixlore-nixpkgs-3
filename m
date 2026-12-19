From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-input-synaptics: 1.10.0 -> 1.10.1
Date: Sat, 19 Dec 2026 22:16:33 +0000
Message-ID: <604824.patch.8bfd7b092ee6@nixpkgs.nixlore.dev>
In-Reply-To: <604824@nixpkgs.nixlore.dev>
References: <604824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604824/commits/8bfd7b092ee6bc3851e7aa6d47e9b3777c8ce914
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-input-synaptics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-input-synaptics/package.nix b/pkgs/by-name/xf/xf86-input-synaptics/package.nix
index 264d4f3db8e4..447a098227eb 100644
--- a/pkgs/by-name/xf/xf86-input-synaptics/package.nix
+++ b/pkgs/by-name/xf/xf86-input-synaptics/package.nix
@@ -16,7 +16,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xf86-input-synaptics";
-  version = "1.10.0";
+  version = "1.10.1";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "driver";
     repo = "xf86-input-synaptics";
     tag = "xf86-input-synaptics-${finalAttrs.version}";
-    hash = "sha256-IHkUxphSV6JOlTzIgXGl5hWb6OphJ9Lyzp/YS2phVQs=";
+    hash = "sha256-1fPfGINalMB1hZ5tNG1T3wi5E1VMYx5exViSCKTW+VU=";
   };
 
   strictDeps = true;
