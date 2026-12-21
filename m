From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] cinnamon: 6.8.6 -> 6.8.7
Date: Mon, 21 Dec 2026 21:34:27 +0000
Message-ID: <605724.patch.7f2f38fce90e@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/7f2f38fce90e52642c9cb39ff38a29c3f0c0ad2f
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon/compare/6.8.6...6.8.7
---
 pkgs/by-name/ci/cinnamon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
index b607387bf640..4dff6316e313 100644
--- a/pkgs/by-name/ci/cinnamon/package.nix
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -91,13 +91,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon";
-  version = "6.8.6";
+  version = "6.8.7";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon";
     tag = finalAttrs.version;
-    hash = "sha256-mihJU8gl5zri6ZmMrhaWI73RgpdxSkxuzjNVLKRQgsE=";
+    hash = "sha256-6I0SUmM9PS40vs2Qa+Zz/21vVAPSEk37d7o8Q72aMmM=";
   };
 
   patches = [
