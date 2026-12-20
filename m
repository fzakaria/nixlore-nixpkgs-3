From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] bulky: 4.5 -> 4.6
Date: Sun, 20 Dec 2026 04:09:05 +0000
Message-ID: <604931.patch.228db3d5be8c@nixpkgs.nixlore.dev>
In-Reply-To: <604931@nixpkgs.nixlore.dev>
References: <604931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604931/commits/228db3d5be8cc82dce9f94930c5fad54602cbe3d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/bulky/compare/4.5...4.6
---
 pkgs/by-name/bu/bulky/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulky/package.nix b/pkgs/by-name/bu/bulky/package.nix
index 5c440f62b85f..67b828985f51 100644
--- a/pkgs/by-name/bu/bulky/package.nix
+++ b/pkgs/by-name/bu/bulky/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bulky";
-  version = "4.5";
+  version = "4.6";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "bulky";
     tag = finalAttrs.version;
-    hash = "sha256-/LdRCyktdBVP44V/Rk4FTFyd9jLmeqzVMYQW0Nb4hkM=";
+    hash = "sha256-TPkrqFjBmE5NV+QSP/E2vrm49QdUeVV/YX2XgqtNqfk=";
   };
 
   nativeBuildInputs = [
