From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vita3k: 4594 -> 4731
Date: Thu, 24 Dec 2026 09:57:33 +0000
Message-ID: <606834.patch.9c89a7ab05d2@nixpkgs.nixlore.dev>
In-Reply-To: <606834@nixpkgs.nixlore.dev>
References: <606834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606834/commits/9c89a7ab05d23c86f14c92689ec890a3ac4810c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vita3k/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index 097e99e244b3..3183eb1e232a 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -27,7 +27,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "vita3k";
-  version = "4594";
+  version = "4731";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,9 +35,9 @@ clangStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Vita3K";
     repo = "Vita3K";
-    rev = "90737a3c3d2f56087b670957d90756fdda3aa567";
+    rev = "9dac1d0d774911a610acb7a18a63921372c565e3";
     fetchSubmodules = true;
-    hash = "sha256-F0IPQbXhPMTRZrPZxAYLFW1EqPZ9+0zmq136LWK/Kp0=";
+    hash = "sha256-mP7P9yl0zEh8CbXrePoDOiV7l8ySf6WTdwfkkCN5L2Y=";
   };
 
   patches = [
