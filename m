From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] calceph: 5.0.1 -> 5.0.2
Date: Fri, 28 Aug 2026 20:54:31 +0000
Message-ID: <557507.patch.a1e08c6cb46f@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/a1e08c6cb46f3f29584cfc52d4545dba8ad33ade
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205431.0yNxoJf_H695Hm4vglbnadnbrxui4rPy-PIehezkF3U@z>

---
 pkgs/by-name/ca/calceph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calceph/package.nix b/pkgs/by-name/ca/calceph/package.nix
index 0556f3038167..e38c5c932485 100644
--- a/pkgs/by-name/ca/calceph/package.nix
+++ b/pkgs/by-name/ca/calceph/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "calceph";
-  version = "5.0.1";
+  version = "5.0.2";
   src = fetchFromGitLab {
     domain = "gitlab.obspm.fr";
     owner = "imcce_calceph";
     repo = "calceph";
     tag = "calceph_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-UZ7u+T00b3CcmLPmOqqHMm4jJ2Ik6lM13fNIBJpdYXY=";
+    hash = "sha256-lWDj3zkWzcXc8IQIEWuGqDEfInzWeCoiHsUw9vSDerc=";
   };
 
   nativeBuildInputs = [
