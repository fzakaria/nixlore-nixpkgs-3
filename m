From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mujoco: 4.1.0 -> 4.2.0
Date: Thu, 17 Dec 2026 08:46:39 +0000
Message-ID: <603588.patch.d6a1f9f7c20f@nixpkgs.nixlore.dev>
In-Reply-To: <603588@nixpkgs.nixlore.dev>
References: <603588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603588/commits/d6a1f9f7c20f48ede0e5bc620fea995eb547569a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/4.1.0...4.2.0

Changelog: https://mujoco.readthedocs.io/en/4.2.0/changelog.html
---
 pkgs/by-name/mu/mujoco/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index 7a132e7ecb40..dcfb69d30e83 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -90,7 +90,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "4.1.0";
+  version = "4.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-4VI5LhtMV+wkO7OCZQZbdUrY9R2V7meJ/Rk1tvsWCnI=";
+    hash = "sha256-UKqk+WVGHWKd3xPfvlNmcCwrlrvq5n4ipP5xPAFr3VU=";
   };
 
   patches = [
