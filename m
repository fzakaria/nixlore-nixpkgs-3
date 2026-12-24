From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dartsim: 6.20.4 -> 6.20.6
Date: Thu, 24 Dec 2026 05:15:00 +0000
Message-ID: <606780.patch.723e1b93b118@nixpkgs.nixlore.dev>
In-Reply-To: <606780@nixpkgs.nixlore.dev>
References: <606780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606780/commits/723e1b93b118ab1e36433bd20839cda37ae40009
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dartsim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index 61e08c9b955a..8218f5d70f14 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -45,13 +45,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dartsim";
-  version = "6.20.4";
+  version = "6.20.6";
 
   src = fetchFromGitHub {
     owner = "dartsim";
     repo = "dart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FyhqwUSVqzR+a+D8m5BxDucgXh3JeyDEDccbM+qM4xc=";
+    hash = "sha256-cxAE3qMytF0FHLVhwp7UeEsbwNK+VGS8G6M+tepKBbQ=";
   };
 
   buildFlags =
