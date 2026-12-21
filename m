From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocitty: 1.1.2 -> 1.1.3
Date: Mon, 21 Dec 2026 15:28:30 +0000
Message-ID: <605584.patch.23c46a85f98c@nixpkgs.nixlore.dev>
In-Reply-To: <605584@nixpkgs.nixlore.dev>
References: <605584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605584/commits/23c46a85f98c50d58e5d8f497675fc688e31c174
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xapp-project/velocitty/compare/1.1.2...1.1.3
---
 pkgs/by-name/ve/velocitty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/velocitty/package.nix b/pkgs/by-name/ve/velocitty/package.nix
index 2413387c890e..21e6c7a3f33f 100644
--- a/pkgs/by-name/ve/velocitty/package.nix
+++ b/pkgs/by-name/ve/velocitty/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocitty";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "velocitty";
     tag = finalAttrs.version;
-    hash = "sha256-kpE9DIyKiJL23QXFeDRoNXV+UA6hDVsfBappwZRwUew=";
+    hash = "sha256-z8rmRDdKSXP9z1RMVVFAYz4T4HIbzggrPd1RDkO/R/4=";
   };
 
   strictDeps = true;
