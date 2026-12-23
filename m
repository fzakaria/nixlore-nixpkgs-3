From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-12-19 -> 2026-12-23
Date: Wed, 23 Dec 2026 20:32:52 +0000
Message-ID: <606623.patch.1537bc7d3d2f@nixpkgs.nixlore.dev>
In-Reply-To: <606623@nixpkgs.nixlore.dev>
References: <606623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606623/commits/1537bc7d3d2f3a3bb03f1117211e84c5ab7c9479
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-19...2026-12-23
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index dc9c66367232..acc02df67658 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-19";
+  version = "2026-12-23";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-o/S2Wu+pC5J9k09JmALbiOY6fyvvNA/uCWx8FCCmdoY=";
+    hash = "sha256-7QIUa7nVB5h2u6qK4Ig25eUjB5q6G+GjLnNfp94Oj0c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
