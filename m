From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snappymail: 2.38.2 -> 3.1.4
Date: Sun, 27 Dec 2026 13:48:03 +0000
Message-ID: <608057.patch.894cf1a35762@nixpkgs.nixlore.dev>
In-Reply-To: <608057@nixpkgs.nixlore.dev>
References: <608057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608057/commits/894cf1a357628073b63103c30fefe09590a2629b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 366f65cc43a7fc79772aeb9baa2086fa8a54a28b)
---
 pkgs/by-name/sn/snappymail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snappymail/package.nix b/pkgs/by-name/sn/snappymail/package.nix
index d53ffe1017b2..f396f59eda63 100644
--- a/pkgs/by-name/sn/snappymail/package.nix
+++ b/pkgs/by-name/sn/snappymail/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "snappymail";
-  version = "2.38.2";
+  version = "3.1.4";
 
   src = fetchurl {
     url = "https://github.com/the-djmaze/snappymail/releases/download/v${version}/snappymail-${version}.tar.gz";
-    sha256 = "sha256-cfHYqQZcyc993QZPXEfMeyVctw5qVnE2R/xz1LeeM+w=";
+    sha256 = "sha256-isLfpMeeNEtbBDvizt1cjhij+XE5WoyXcfx5udJ3QXM=";
   };
 
   sourceRoot = "snappymail";
