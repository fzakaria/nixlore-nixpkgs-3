From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.40 -> 2.2.47
Date: Fri, 18 Dec 2026 08:39:05 +0000
Message-ID: <604099.patch.9d2845ae6de0@nixpkgs.nixlore.dev>
In-Reply-To: <604099@nixpkgs.nixlore.dev>
References: <604099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604099/commits/9d2845ae6de000aed0b347fcc09855606054248a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index bdb771415c77..144957f7962a 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.40";
+  version = "2.2.47";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-te5dugwyyVfxZDV8whk091b2+x460ugEGJyi+0TfhCk=";
+      hash = "sha256-G/xdPak88H/RmAaB5yRcH7JJbnEgtY6yHc4nvcBdRcc=";
     };
 
   patches = [
