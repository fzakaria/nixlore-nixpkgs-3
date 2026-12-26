From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stevenblack-blocklist: 3.16.137 -> 3.16.138
Date: Sat, 26 Dec 2026 07:06:45 +0000
Message-ID: <607543.patch.091af6fb6e0d@nixpkgs.nixlore.dev>
In-Reply-To: <607543@nixpkgs.nixlore.dev>
References: <607543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607543/commits/091af6fb6e0d3eab030d7e9a5bac1de525b97cb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stevenblack-blocklist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stevenblack-blocklist/package.nix b/pkgs/by-name/st/stevenblack-blocklist/package.nix
index 5275f7e04d1f..5bfc8a536176 100644
--- a/pkgs/by-name/st/stevenblack-blocklist/package.nix
+++ b/pkgs/by-name/st/stevenblack-blocklist/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stevenblack-blocklist";
-  version = "3.16.137";
+  version = "3.16.138";
 
   src = fetchFromGitHub {
     owner = "StevenBlack";
     repo = "hosts";
     tag = finalAttrs.version;
-    hash = "sha256-AskZpshhBtBwjvoHO3nj2y+ErX2qiM/ASfJP/u8ycTQ=";
+    hash = "sha256-+h+T783UC/MJBDZMxtF2ygIL1IArY5HGQUsrwwyWEPM=";
   };
 
   outputs = [
