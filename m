From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] which: 2.25 -> 2.26
Date: Thu, 24 Dec 2026 03:28:37 +0000
Message-ID: <606765.patch.14b5df8b513a@nixpkgs.nixlore.dev>
In-Reply-To: <606765@nixpkgs.nixlore.dev>
References: <606765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606765/commits/14b5df8b513a7fa60c6e05c8cf27c608b0362f88
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/which/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/which/package.nix b/pkgs/by-name/wh/which/package.nix
index 51043d18ab47..cb86bca49634 100644
--- a/pkgs/by-name/wh/which/package.nix
+++ b/pkgs/by-name/wh/which/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "which";
-  version = "2.25";
+  version = "2.26";
 
   src = fetchurl {
     url = "mirror://gnu/which/which-${finalAttrs.version}.tar.gz";
-    hash = "sha256-HLg+T3AuYLghGrXsTCr7qxsd7IAglFan0vr3WE7SJeo=";
+    hash = "sha256-dY3H1vtEuaKBKiiEysxtGSJ90yWNFlNXOBp1LPqU9LI=";
   };
   patches = [
     ./gcc15.patch
