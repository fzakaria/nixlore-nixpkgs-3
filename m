From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulky: 4.5 -> 4.6
Date: Sun, 20 Dec 2026 08:47:55 +0000
Message-ID: <604985.patch.b41607465637@nixpkgs.nixlore.dev>
In-Reply-To: <604985@nixpkgs.nixlore.dev>
References: <604985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604985/commits/b4160746563700d40b6fd1de2af2257a4b150b12
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxmint/bulky/compare/4.5...4.6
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
