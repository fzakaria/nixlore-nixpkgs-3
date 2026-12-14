From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odamex: 12.3.0 -> 12.4.0
Date: Mon, 14 Dec 2026 06:04:56 +0000
Message-ID: <602199.patch.ab3f43299421@nixpkgs.nixlore.dev>
In-Reply-To: <602199@nixpkgs.nixlore.dev>
References: <602199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602199/commits/ab3f43299421affd33789ac3ce9bd0be1aacd976
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9136f3709202fae113653a4f689c3b451c0cbcc6)
---
 pkgs/by-name/od/odamex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index 972b7a209065..7d1a2d0689f2 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -43,13 +43,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odamex";
-  version = "12.3.0";
+  version = "12.4.0";
 
   src = fetchFromGitHub {
     owner = "odamex";
     repo = "odamex";
     tag = finalAttrs.version;
-    hash = "sha256-JT8flyIEHfCejJnRd+bpUGKNAM746i51EuTItLho5WE=";
+    hash = "sha256-vIcU/7nCpxZCooU76TTteQffAtjatX2QMDZvc/isGIY=";
     fetchSubmodules = true;
   };
 
