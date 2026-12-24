From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] constrict: 26.4 -> 26.10
Date: Thu, 24 Dec 2026 09:41:07 +0000
Message-ID: <606832.patch.bea8c9e7387d@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/bea8c9e7387de45c8bca76dfe110cc67fc9aeb9b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094107.Vyz_5hU2E-vguhbC12EdFZTmS_9xekPb1rIixAyIoYs@z>

changelog: https://gitlab.gnome.org/World/Constrict/-/releases/26.10

diff: https://gitlab.gnome.org/World/Constrict/-/compare/26.4...26.10
(cherry picked from commit 0a40ca320c7dcdc3ec882a1e15d4abe6f5b589ad)
---
 pkgs/by-name/co/constrict/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
index 1fcd49ff7f20..996685d3bee3 100644
--- a/pkgs/by-name/co/constrict/package.nix
+++ b/pkgs/by-name/co/constrict/package.nix
@@ -21,7 +21,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "constrict";
-  version = "26.4";
+  version = "26.10";
   pyproject = false; # Built with meson
 
   src = fetchFromGitLab {
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "Constrict";
     tag = finalAttrs.version;
-    hash = "sha256-UYdWPjwemqhGGk+GfTzPc2IpVdCCNerbXnwx31rmZIg=";
+    hash = "sha256-O0Hi9z1+WJ2eIU76kvUnXNDpYgT0eiLccpNA7TCIVF0=";
   };
 
   nativeBuildInputs = [
