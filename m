From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-12-10 -> 0-unstable-2026-12-21
Date: Tue, 22 Dec 2026 17:51:29 +0000
Message-ID: <606049.patch.7a82e603b3a8@nixpkgs.nixlore.dev>
In-Reply-To: <606049@nixpkgs.nixlore.dev>
References: <606049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606049/commits/7a82e603b3a86a0b40fcdc8b4c7c83cfefb7f141
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index c59ebf3c1d42..547cd1c0cc34 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -33,14 +33,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-12-10";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "01821526971234923bc13a67bb3296556b56260f";
+    rev = "d3ea91de7c80dbf1d4833c1e636ca4c9efe42630";
     fetchSubmodules = true;
-    hash = "sha256-l+Hlq02ut9G3vs2cVncDLbFSPFcXhiBMMQoz3u6Yrbo=";
+    hash = "sha256-yMQnhAWL0Yi2qB2A0JqbiKdUU2E+TU8N0+pPplY9uT0=";
   };
 
   postPatch = ''
