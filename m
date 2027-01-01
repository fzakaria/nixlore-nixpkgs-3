From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfutils: 0.196 -> 0.197
Date: Fri, 01 Jan 2027 23:38:26 +0000
Message-ID: <610355.patch.b707fdadffc9@nixpkgs.nixlore.dev>
In-Reply-To: <610355@nixpkgs.nixlore.dev>
References: <610355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610355/commits/b707fdadffc93dc492da558085e495418c8cf6a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101233826.FqSsv8YIr1DHrGoGKCA_8PIF4ipBW7yP5dv8QqYo-Ik@z>

---
 pkgs/by-name/el/elfutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index 937346047700..449c8e4e8527 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -28,11 +28,11 @@
 # TODO: Look at the hardcoded paths to kernel, modules etc.
 stdenv.mkDerivation (finalAttrs: {
   pname = "elfutils";
-  version = "0.196";
+  version = "0.197";
 
   src = fetchurl {
     url = "https://sourceware.org/elfutils/ftp/${finalAttrs.version}/elfutils-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-/VzGt3rWdzysk8s/QV+TGKw7NFXuz4Afa0p0LE9scgk=";
+    hash = "sha256-H99SXyLc95bZmpm6PqAKH3sa5UIbxi6EQ6cIkguZuQQ=";
   };
 
   patches = [
