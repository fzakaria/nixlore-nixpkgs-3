From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-12-23 -> 2026-12-24
Date: Sun, 27 Dec 2026 08:25:12 +0000
Message-ID: <607956.patch.40d49c189d9e@nixpkgs.nixlore.dev>
In-Reply-To: <607956@nixpkgs.nixlore.dev>
References: <607956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607956/commits/40d49c189d9ed4b59aa288fced1001b5b3c31860
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index acc02df67658..8d47ac38ca72 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-23";
+  version = "2026-12-24";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-7QIUa7nVB5h2u6qK4Ig25eUjB5q6G+GjLnNfp94Oj0c=";
+    hash = "sha256-v4YRRJZ9jOG+s166QJMCIi/ON3eAEMFA/4Ne48UGUBE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
