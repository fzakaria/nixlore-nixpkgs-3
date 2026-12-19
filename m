From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-12-16 -> 2026-12-19
Date: Sat, 19 Dec 2026 20:22:44 +0000
Message-ID: <604788.patch.85387dd8e526@nixpkgs.nixlore.dev>
In-Reply-To: <604788@nixpkgs.nixlore.dev>
References: <604788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604788/commits/85387dd8e526e7b3c1ce111b0f95e7a41fca869f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-16...2026-12-19
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 41186620850b..dc9c66367232 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-16";
+  version = "2026-12-19";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-tthaRWVqNwP46qAkW2kMGO4VnJo9Ulo86q+Wk7u79MA=";
+    hash = "sha256-o/S2Wu+pC5J9k09JmALbiOY6fyvvNA/uCWx8FCCmdoY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
