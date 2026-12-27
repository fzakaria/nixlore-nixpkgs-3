From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidfuzz-cpp: 4.1.0 -> 4.2.0
Date: Sun, 27 Dec 2026 21:02:53 +0000
Message-ID: <608214.patch.9d59c1c80922@nixpkgs.nixlore.dev>
In-Reply-To: <608214@nixpkgs.nixlore.dev>
References: <608214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608214/commits/9d59c1c8092227c8ea56c98640987c31c8fcf676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rapidfuzz/rapidfuzz-cpp/compare/v4.1.0...v4.2.0

Changelog: https://github.com/rapidfuzz/rapidfuzz-cpp/blob/v4.2.0/CHANGELOG.md
---
 pkgs/by-name/ra/rapidfuzz-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
index 03464bbd85d3..070a21f21cee 100644
--- a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
+++ b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapidfuzz-cpp";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "rapidfuzz-cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QmaoqafyV63SJj+emb8L9LN9sbD6fk/sONEgxnoK9FQ=";
+    hash = "sha256-fo6HZlgjsSVm4Oz8pfnhP1GTOQLBA6bnvXxK6FATCZk=";
   };
 
   nativeBuildInputs = [
