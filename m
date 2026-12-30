From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.47 -> 2.2.48
Date: Wed, 30 Dec 2026 14:55:20 +0000
Message-ID: <609463.patch.ab8cf794e9ca@nixpkgs.nixlore.dev>
In-Reply-To: <609463@nixpkgs.nixlore.dev>
References: <609463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609463/commits/ab8cf794e9cad2ceed83eecf371e7d614f76f9cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 144957f7962a..17ab6a1c9ffe 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.47";
+  version = "2.2.48";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-G/xdPak88H/RmAaB5yRcH7JJbnEgtY6yHc4nvcBdRcc=";
+      hash = "sha256-BUmn8X4zy7JQjRwdPxJhyoljRNuUnXQHIwl2ggEt2Ow=";
     };
 
   patches = [
