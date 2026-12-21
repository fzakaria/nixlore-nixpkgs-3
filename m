From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <git@baksa.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fdroidserver: 2.4.5-unstable-2026-06-11 -> 2.4.6-unstable-2026-12-16
Date: Mon, 21 Dec 2026 21:01:30 +0000
Message-ID: <605711.patch.14214538a9ac@nixpkgs.nixlore.dev>
In-Reply-To: <605711@nixpkgs.nixlore.dev>
References: <605711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605711/commits/14214538a9ac56242e85eab6070ea47f0cc9cf11
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index baf31408a27e..69527a93d391 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -28,15 +28,15 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "fdroidserver";
-  version = "2.4.5-unstable-2026-06-11";
+  version = "2.4.6-unstable-2026-12-16";
 
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
-    rev = "00932d0a715b43b3ecf8da44826abf2ba65dd8b4";
-    hash = "sha256-ye+Zv8WreTXS+1dZZ6b56zPiRmcBrM2ea2nFcotrduQ=";
+    rev = "08c94c9e0062da004b841727164a55301127d07b";
+    hash = "sha256-BMh7bEEJ1bQWcgw0nPZTa+DxQgzeWQ/DS9xAm1w3hBA=";
   };
 
   pythonRemoveDeps = [
