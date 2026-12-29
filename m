From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3beans: 0-unstable-2026-12-15 -> 0-unstable-2026-12-27
Date: Tue, 29 Dec 2026 11:38:26 +0000
Message-ID: <608890.patch.285280f059b1@nixpkgs.nixlore.dev>
In-Reply-To: <608890@nixpkgs.nixlore.dev>
References: <608890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608890/commits/285280f059b136704b619393dad699bd6b6041bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3beans/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
index 778166552d3b..eebc7e65de05 100644
--- a/pkgs/by-name/_3/_3beans/package.nix
+++ b/pkgs/by-name/_3/_3beans/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "3beans";
-  version = "0-unstable-2026-12-15";
+  version = "0-unstable-2026-12-27";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Hydr8gon";
     repo = "3Beans";
-    rev = "43b92eb49e9df60c86220ef50f766fc1e8329206";
-    hash = "sha256-QZhQZa8KthWpkqtquP4i0Fq4xt+DedPn8mTv9vwfaAQ=";
+    rev = "d4771f68c839d8875334498940379ab0a97ce32f";
+    hash = "sha256-pAzwImX09PF6mhPwQzkGJQD86Tt3LST8Zb4oFNYshVg=";
   };
 
   nativeBuildInputs = [
