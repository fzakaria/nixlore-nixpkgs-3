From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intersphinx-registry: 0.2612.2 -> 0.2612.24
Date: Fri, 01 Jan 2027 16:45:33 +0000
Message-ID: <610220.patch.dc920d1bbc98@nixpkgs.nixlore.dev>
In-Reply-To: <610220@nixpkgs.nixlore.dev>
References: <610220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610220/commits/dc920d1bbc9862dad8b079b7703a9410c58bf5f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/intersphinx-registry/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intersphinx-registry/default.nix b/pkgs/development/python-modules/intersphinx-registry/default.nix
index 045c1a3087f2..f41c2bb12a53 100644
--- a/pkgs/development/python-modules/intersphinx-registry/default.nix
+++ b/pkgs/development/python-modules/intersphinx-registry/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "intersphinx-registry";
-  version = "0.2612.2";
+  version = "0.2612.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Quansight-labs";
     repo = "intersphinx_registry";
     tag = finalAttrs.version;
-    hash = "sha256-QhXE5NEWUBvmY+LxV7+HHIvGNGS4fDE9w7kEnTxhBt8=";
+    hash = "sha256-1+PK8tXkkAobjTrJMY4ALW+mVY4Gf5tpdLDUgCN5Lfo=";
   };
 
   nativeBuildInputs = [
