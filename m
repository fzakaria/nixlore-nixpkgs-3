From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] descent3-unwrapped: 1.5.0-beta-unstable-2026-11-24 -> 1.5.0-beta-unstable-2026-12-21
Date: Sat, 26 Dec 2026 19:18:47 +0000
Message-ID: <607734.patch.fc8efc7cc7c1@nixpkgs.nixlore.dev>
In-Reply-To: <607734@nixpkgs.nixlore.dev>
References: <607734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607734/commits/fc8efc7cc7c1042e6c22111891cd336c2dfd8b7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/descent3-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/descent3-unwrapped/package.nix b/pkgs/by-name/de/descent3-unwrapped/package.nix
index ad11a5b9b9e2..64e7069ce401 100644
--- a/pkgs/by-name/de/descent3-unwrapped/package.nix
+++ b/pkgs/by-name/de/descent3-unwrapped/package.nix
@@ -20,11 +20,11 @@ stdenv.mkDerivation rec {
   # the wrapped version of Descent 3. Once there’s a stable version of Descent
   # 3 that supports the -additionaldir command-line option, we can stop using
   # an unstable version of Descent 3.
-  version = "1.5.0-beta-unstable-2026-11-24";
+  version = "1.5.0-beta-unstable-2026-12-21";
   src = fetchFromGitHub {
     owner = "DescentDevelopers";
     repo = "Descent3";
-    rev = "f5ba8c2379dbf955a4d1578a4988e2253221af5e";
+    rev = "f139fddff5cf50868c882b8e3c2f081419a5bfc7";
     leaveDotGit = true;
     # Descent 3 is supposed to display its Git commit hash in the bottom right
     # corner of the main menu. That feature only works if either the .git
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
       git rev-parse --verify HEAD | tr --delete '\n' > git-hash.txt
       rm -r .git
     '';
-    hash = "sha256-kJbBRxE3aShXohn7MPQmLBiD4ucqh2aLqPeYN/XE/zQ=";
+    hash = "sha256-aaN6+B0oCZhdHjFKqEOqUpl/mx9FYlYNn4hP3yK/B+0=";
   };
 
   hardeningDisable = [ "format" ];
