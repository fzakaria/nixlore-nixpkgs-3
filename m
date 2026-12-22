From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobox: 1.8.2.5 -> 1.8.2.6
Date: Tue, 22 Dec 2026 19:09:27 +0000
Message-ID: <606067.patch.2fcc11527a96@nixpkgs.nixlore.dev>
In-Reply-To: <606067@nixpkgs.nixlore.dev>
References: <606067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606067/commits/2fcc11527a966a075f0bd1b2cadbb81a185b5383
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ace0e1e07a7bc4ab68cb3efd5cd6d77bcbab6ea)
---
 pkgs/by-name/di/distrobox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/distrobox/package.nix b/pkgs/by-name/di/distrobox/package.nix
index 557dd02b0bcf..194f064deb24 100644
--- a/pkgs/by-name/di/distrobox/package.nix
+++ b/pkgs/by-name/di/distrobox/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "distrobox";
-  version = "1.8.2.5";
+  version = "1.8.2.6";
 
   src = fetchFromGitHub {
     owner = "89luca89";
     repo = "distrobox";
     tag = finalAttrs.version;
-    hash = "sha256-sqMtB5THrspxkapB8eBfb9LNEnghE0UolivOvOEf7cs=";
+    hash = "sha256-T5XRRjay9wlTj4S2fpl2H/A7YWQukDLtMalwpu9LFBE=";
   };
 
   dontConfigure = true;
