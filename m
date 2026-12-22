From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luxtorpeda-bin: 77.1.0 -> 78.0.0
Date: Tue, 22 Dec 2026 23:34:17 +0000
Message-ID: <606204.patch.3450dd77229f@nixpkgs.nixlore.dev>
In-Reply-To: <606204@nixpkgs.nixlore.dev>
References: <606204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606204/commits/3450dd77229fb5859f1d95fe7ca1d4986343201d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/luxtorpeda/luxtorpeda/releases/tag/v78.0.0
Diff: https://codeberg.org/luxtorpeda/luxtorpeda/compare/v77.1.0...v78.0.0
---
 pkgs/by-name/lu/luxtorpeda-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luxtorpeda-bin/package.nix b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
index 004ca5559814..3377a31dce70 100644
--- a/pkgs/by-name/lu/luxtorpeda-bin/package.nix
+++ b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "luxtorpeda-bin";
-  version = "77.1.0";
+  version = "78.0.0";
 
   steamDisplayName = "Luxtorpeda";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://codeberg.org/luxtorpeda/luxtorpeda/releases/download/v${finalAttrs.version}/luxtorpeda-v${finalAttrs.version}.tar.xz";
-        hash = "sha256-9UR+VRDvyUIBHr9j0+pdi3qtK6M878QsaDhwb2oe7ow=";
+        hash = "sha256-gUlwt2ytWs9aXsLH7ziWj0O2LFu/QkB5E26RhfXESKE=";
       };
       toolName = "Luxtorpeda";
     };
