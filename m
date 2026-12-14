From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gecode: 6.6.1 -> 6.6.2
Date: Mon, 14 Dec 2026 10:13:38 +0000
Message-ID: <602265.patch.84d624f254c2@nixpkgs.nixlore.dev>
In-Reply-To: <602265@nixpkgs.nixlore.dev>
References: <602265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602265/commits/84d624f254c283409dd6177a81a30f3b1b573553
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ae53775a01f99e0339bfbcd281520319d4b16c5)
---
 pkgs/by-name/ge/gecode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gecode/package.nix b/pkgs/by-name/ge/gecode/package.nix
index da42c445e232..51d781091916 100644
--- a/pkgs/by-name/ge/gecode/package.nix
+++ b/pkgs/by-name/ge/gecode/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gecode";
-  version = "6.6.1";
+  version = "6.6.2";
 
   src = fetchFromGitHub {
     owner = "Gecode";
     repo = "gecode";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-kKwjEC2bOekB8ZIJtAPm2Ky6WM/yc4oj5YnGH6BqI8Q=";
+    hash = "sha256-SQ8wB5uiLCC9KSktVsJrc12DzHjEChj1fMoeIbe+n9w=";
   };
 
   enableParallelBuilding = true;
