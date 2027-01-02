From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] exploitdb: 2026-12-24 -> 2026-12-29
Date: Sat, 02 Jan 2027 14:11:04 +0000
Message-ID: <610635.patch.3a008f0b0db3@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/3a008f0b0db32a48089c3d6d7a30a3d89c7154f5
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-24...2026-12-29
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 8d47ac38ca72..adb8e362bbdd 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-24";
+  version = "2026-12-29";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-v4YRRJZ9jOG+s166QJMCIi/ON3eAEMFA/4Ne48UGUBE=";
+    hash = "sha256-CrsdkPt7M898azC7Pau3tKUHIZF0FM5BrPaeTGXhuC0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
