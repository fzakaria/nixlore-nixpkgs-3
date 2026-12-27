From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] graphviz: 16.1.2 -> 16.1.3
Date: Sun, 27 Dec 2026 00:45:00 +0000
Message-ID: <607833.patch.47270f389a17@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/47270f389a17a88826205b749a55b882bf541a58
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/graphviz/graphviz/-/compare/16.1.2...16.1.3

Changelog: https://gitlab.com/graphviz/graphviz/-/blob/16.1.3/CHANGELOG.md
---
 pkgs/by-name/gr/graphviz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
index ca6e02d87661..1623edf98745 100644
--- a/pkgs/by-name/gr/graphviz/package.nix
+++ b/pkgs/by-name/gr/graphviz/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphviz";
-  version = "16.1.2";
+  version = "16.1.3";
 
   src = fetchFromGitLab {
     owner = "graphviz";
     repo = "graphviz";
     tag = finalAttrs.version;
-    hash = "sha256-iT5d8w0LYmR28qvvBvkuD0miYvp/EhxmstEvmSiSPPk=";
+    hash = "sha256-zs8cAy3I/tOzaZj59hPP55JitLidPeR37izrysdGr2I=";
   };
 
   nativeBuildInputs = [
