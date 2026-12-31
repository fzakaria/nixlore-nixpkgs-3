From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsystem4: 1.0.0-unstable-2026-12-17 -> 1.0.0-unstable-2026-12-22
Date: Thu, 31 Dec 2026 00:23:27 +0000
Message-ID: <609633.patch.2d57cf12fc39@nixpkgs.nixlore.dev>
In-Reply-To: <609633@nixpkgs.nixlore.dev>
References: <609633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609633/commits/2d57cf12fc3916d178f0aa506d3e62cefb13dfcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231002327.0jBbi7JqWdPk4ELBqnEFdG89ceKnL0jeCk93XmEgDwg@z>

---
 pkgs/by-name/xs/xsystem4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xs/xsystem4/package.nix b/pkgs/by-name/xs/xsystem4/package.nix
index 716ace751123..f31b5d3fb787 100644
--- a/pkgs/by-name/xs/xsystem4/package.nix
+++ b/pkgs/by-name/xs/xsystem4/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xsystem4";
-  version = "1.0.0-unstable-2026-12-17";
+  version = "1.0.0-unstable-2026-12-22";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,9 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "nunuhara";
     repo = "xsystem4";
-    rev = "65427de689f7df33538abe172b453dd1874a3851";
+    rev = "5d7336a6eee927b63833bbba4c40316360238f35";
     fetchSubmodules = true;
-    hash = "sha256-Ab3qxWjzu2H2/eZLqJTP2QW9HfLxA55iMwwyhKMOvfY=";
+    hash = "sha256-3ihpChAMRebhU1M72+/f6ryOkfkHGQPaOWnq7N97Anw=";
   };
 
   postPatch = ''
