From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-mgba: 0-unstable-2026-12-02 -> 0-unstable-2026-12-27
Date: Wed, 30 Dec 2026 13:56:25 +0000
Message-ID: <609442.patch.0208a09564a0@nixpkgs.nixlore.dev>
In-Reply-To: <609442@nixpkgs.nixlore.dev>
References: <609442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609442/commits/0208a09564a05d8bd3da2b28e24e22cbd98731a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-mgba/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-mgba/package.nix b/pkgs/by-name/hi/highscore-mgba/package.nix
index 05bf5dffa3e1..1bfdaacfa5d0 100644
--- a/pkgs/by-name/hi/highscore-mgba/package.nix
+++ b/pkgs/by-name/hi/highscore-mgba/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "highscore-mgba";
-  version = "0-unstable-2026-12-02";
+  version = "0-unstable-2026-12-27";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "mgba";
-    rev = "fd43d9183f1c382feee4ce32ce8037a744163e05";
-    hash = "sha256-3z4zK2boY5uuBhCsDixV65lMt/nZ/IuZy71HJEuVrOo=";
+    rev = "9922db6600ffb97345311aae19875a49b7d39a08";
+    hash = "sha256-ewzYRf2AJtHIu9DNSgqZDL261ODs7fCmsCkM4y+941o=";
   };
 
   outputs = [
