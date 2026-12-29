From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clboss: 0.17.3 -> 0.17.4
Date: Tue, 29 Dec 2026 09:39:59 +0000
Message-ID: <608857.patch.7df59b428b41@nixpkgs.nixlore.dev>
In-Reply-To: <608857@nixpkgs.nixlore.dev>
References: <608857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608857/commits/7df59b428b419e90e4a69015b526504edb89a660
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ksedgwic/clboss/releases/tag/v0.17.4

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/cl/clboss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clboss/package.nix b/pkgs/by-name/cl/clboss/package.nix
index 948567cfd779..ee7c459259a4 100644
--- a/pkgs/by-name/cl/clboss/package.nix
+++ b/pkgs/by-name/cl/clboss/package.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clboss";
-  version = "0.17.3";
+  version = "0.17.4";
 
   # The release tarball includes the pre-generated file `commit_hash.h` that is required for building
   src = fetchzip {
     url = "https://github.com/ksedgwic/clboss/releases/download/v${finalAttrs.version}/clboss-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-KAe9E1C68afnwKYyvPJubcKHNhJiIAqPH4/hQxk9Ugw=";
+    hash = "sha256-T27Klmb2ngqItRQmPSjT1KqCjO5EdYuD3KP+8nf8hX8=";
   };
 
   strictDeps = true;
