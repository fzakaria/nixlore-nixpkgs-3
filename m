From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: 0-unstable-2026-12-10 -> 0-unstable-2026-12-19
Date: Mon, 21 Dec 2026 07:46:41 +0000
Message-ID: <605371.patch.6ebef0982d21@nixpkgs.nixlore.dev>
In-Reply-To: <605371@nixpkgs.nixlore.dev>
References: <605371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605371/commits/6ebef0982d21e9f0cae08987bf72d8608253149f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a4423f3dcab13435e3dae1d657409ffcc661dfc)
---
 pkgs/by-name/do/dokieli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 7bf3cc1b8d97..8f77f2ecab27 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2026-12-10";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "dokieli";
     repo = "dokieli";
-    rev = "36249c02ed242616ac19fda10b3ee9bf29834bc3";
-    hash = "sha256-5HyRi3Ws0JfMHXV+qsGgqmIJCSeGO+WuSDx1xcLEacI=";
+    rev = "13e1da17dc7b4990c6ecb94bef3a3b66efbb27f8";
+    hash = "sha256-rLp8wan0lK1jWSNhaLfhriaUls/QRz2SUN6RKRFcOJo=";
   };
 
   # fails in `preInstall` without doing this
