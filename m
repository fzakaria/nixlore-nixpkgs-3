From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] necesse-server: 1.4.0-27036130 -> 1.4.0-27112537
Date: Fri, 18 Dec 2026 23:35:22 +0000
Message-ID: <604448.patch.3ebde727cb58@nixpkgs.nixlore.dev>
In-Reply-To: <604448@nixpkgs.nixlore.dev>
References: <604448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604448/commits/3ebde727cb582efbe8ba10bd1a09a922ea9c6785
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a9e4e49374ad3c071e29dc9a7eb683674032f65)
---
 pkgs/by-name/ne/necesse-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
index fc036c3f0431..520e4f2dd9e6 100644
--- a/pkgs/by-name/ne/necesse-server/package.nix
+++ b/pkgs/by-name/ne/necesse-server/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.4.0-27036130";
+  version = "1.4.0-27112537";
   urlVersion = lib.replaceStrings [ "." ] [ "-" ] version;
 
 in
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchzip {
     url = "https://necessegame.com/server/download/necesse-server-linux64-${urlVersion}.zip";
-    hash = "sha256-XQ1U2vy+ZN4EQcwgQ5Cg9cf0pjnzYPIwXyEhEESVMpk=";
+    hash = "sha256-0/j9UlTeNKPgTNrLK+NX4l7lmTAE5QOTBCfJpoqa/Zk=";
   };
 
   # removing packaged jre since we use our own
