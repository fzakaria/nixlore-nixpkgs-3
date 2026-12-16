From: "Andrew Field" <27866671+andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libodb-sqlite: 2.5 -> 2.6
Date: Wed, 16 Dec 2026 11:05:46 +0000
Message-ID: <603151.patch.f9362089074e@nixpkgs.nixlore.dev>
In-Reply-To: <603151@nixpkgs.nixlore.dev>
References: <603151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603151/commits/f9362089074e14db9b9ab191b7b551b74106eadf
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libodb-sqlite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libodb-sqlite/package.nix b/pkgs/by-name/li/libodb-sqlite/package.nix
index 4b9bfd1b7d48..b87ebbbafc3a 100644
--- a/pkgs/by-name/li/libodb-sqlite/package.nix
+++ b/pkgs/by-name/li/libodb-sqlite/package.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libodb-sqlite";
-  version = "2.5.0";
+  version = "2.6.0";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://pkg.cppget.org/1/stable/odb/libodb-sqlite-${finalAttrs.version}.tar.gz";
-    hash = "sha256-soq3OpAlVLum65um9MkJnR4Vgm3nofpPumRRpBCFb70=";
+    hash = "sha256-0VPZ8KTXhqktH/gLQ3OHqmhvSpnqo+eZoYfnK600CF4=";
   };
 
   nativeBuildInputs = [
