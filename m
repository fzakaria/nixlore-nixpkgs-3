From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scotch: 7.0.12 -> 7.0.19
Date: Thu, 31 Dec 2026 03:41:02 +0000
Message-ID: <609699.patch.f889a4fb6772@nixpkgs.nixlore.dev>
In-Reply-To: <609699@nixpkgs.nixlore.dev>
References: <609699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609699/commits/f889a4fb6772e60ddbbaf44e419c42c216cfffbe
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.inria.fr/scotch/scotch/-/compare/v7.0.12...v7.0.19
---
 pkgs/by-name/sc/scotch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index 86ae29ea25a3..622387e8d307 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scotch";
-  version = "7.0.12";
+  version = "7.0.19";
 
   src = fetchFromGitLab {
     domain = "gitlab.inria.fr";
     owner = "scotch";
     repo = "scotch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DE0VCGCSOOeSRIz/LQPCBNSBTNmXQtYAUKm3EeqnDBs=";
+    hash = "sha256-HpdxWJTtaQuIi/w7aEusT+/Qxe0YV6T6uJPLqRDUWLk=";
   };
 
   outputs = [
