From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edencommon: 2026.07.27.00 -> 2026.12.14.00
Date: Tue, 17 Dec 2024 16:02:27 +0000
Message-ID: <365932.patch.fb3005e8ecbc@nixpkgs.nixlore.dev>
In-Reply-To: <365932@nixpkgs.nixlore.dev>
References: <365932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365932/commits/fb3005e8ecbcdfd31e31dae75367114ac394a337
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edencommon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
index 7fabc61feba9..ad45948c05ed 100644
--- a/pkgs/by-name/ed/edencommon/package.nix
+++ b/pkgs/by-name/ed/edencommon/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edencommon";
-  version = "2026.07.27.00";
+  version = "2026.12.14.00";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookexperimental";
     repo = "edencommon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RcLdBurFB4Zk479EHeGZHdNKvSMO1M54HDbxHVEFa7Y=";
+    hash = "sha256-UTJrDwH4e62wumSOgax8SywFJbiWnYsa2FPOZCCD5oE=";
   };
 
   nativeBuildInputs = [
