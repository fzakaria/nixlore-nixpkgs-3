From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] iotas: 2026.8 -> 2026.10
Date: Thu, 24 Dec 2026 09:41:28 +0000
Message-ID: <606832.patch.0b6673581a38@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/0b6673581a38f2bc5f447f6e737274b60bf2ee2a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094128.xopvoxJIP2NI380u0X-Ab64coVXGr56qXWNfVw2mK4U@z>

changelog: https://gitlab.gnome.org/World/iotas/-/blob/2026.10/CHANGELOG.md

diff: https://gitlab.gnome.org/World/iotas/-/compare/2026.8...2026.10
(cherry picked from commit 668cd1e2b93efa8284958218acac065f6398b197)
---
 pkgs/by-name/io/iotas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iotas/package.nix b/pkgs/by-name/io/iotas/package.nix
index 55ecc2ce05f5..f5a0506f4820 100644
--- a/pkgs/by-name/io/iotas/package.nix
+++ b/pkgs/by-name/io/iotas/package.nix
@@ -21,7 +21,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "iotas";
-  version = "2026.8";
+  version = "2026.10";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "iotas";
     tag = finalAttrs.version;
-    hash = "sha256-qzJvo2Qi85thuzs1rbdFwAJ7VvJEN8H0lcFMro/mRI4=";
+    hash = "sha256-DrVXCBImlrCgsl6coJP8SFC0h6CKPAlL6dXKc0/F5YY=";
   };
 
   nativeBuildInputs = [
