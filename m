From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] iets: 0.5.0 -> 0.5.1
Date: Fri, 18 Dec 2026 23:02:43 +0000
Message-ID: <604439.patch.daf4b8418d26@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/daf4b8418d26e573d19e3da9ffae050df1581dd0
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numtide/iets/compare/v0.5.0...v0.5.1

Changelog: https://github.com/numtide/iets/releases/tag/v0.5.1
---
 pkgs/by-name/ie/iets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ie/iets/package.nix b/pkgs/by-name/ie/iets/package.nix
index 15eb5f2ea560..edc3f56cb9ee 100644
--- a/pkgs/by-name/ie/iets/package.nix
+++ b/pkgs/by-name/ie/iets/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iets";
-  version = "0.5.0";
+  version = "0.5.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "numtide";
     repo = "iets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YNp19nYYbH9I+uNQUqLJvmdFiwEiVm0NWLC/Ar4QepM=";
+    hash = "sha256-h79WbLKIh53AZrM+dLIU8SzFK0YYgxNhSDFepmgl+8A=";
   };
 
-  cargoHash = "sha256-IN3mH+Z8tvveOAuSptfJgCcbyRYcTdd22cJ8/eJRrdI=";
+  cargoHash = "sha256-skhEDbodZKzBxtchrNSTP8gKdcm/6dBnJYEGwukOI9Q=";
 
   nativeBuildInputs = [
     pkg-config
