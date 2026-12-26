From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iets: 0.5.0 -> 0.5.1
Date: Sat, 26 Dec 2026 20:59:16 +0000
Message-ID: <607767.patch.6e31130f1e3a@nixpkgs.nixlore.dev>
In-Reply-To: <607767@nixpkgs.nixlore.dev>
References: <607767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607767/commits/6e31130f1e3ad551b9ab2d3c9609018202697773
X-GitHub-Login: GaetanLepage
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
