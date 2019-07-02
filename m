From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] sage: 8.9.beta2 -> 8.9.beta3
Date: Tue, 02 Jul 2019 21:01:25 +0000
Message-ID: <64193.patch.b884552c35f8@nixpkgs.nixlore.dev>
In-Reply-To: <64193@nixpkgs.nixlore.dev>
References: <64193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64193/commits/b884552c35f872c9b4d4ff64327fd7fdd28cfc78
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage-src.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index e2e1e1d0647a..3fd1601fe5ef 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -10,14 +10,14 @@
 # all get the same sources with the same patches applied.
 
 stdenv.mkDerivation rec {
-  version = "8.9.beta2";
+  version = "8.9.beta3";
   pname = "sage-src";
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "sage";
     rev = version;
-    sha256 = "1cyfdkam9inai7ps1jblagb9kl9wd8kk06m4vhbjmfymvk36q4jf";
+    sha256 = "035nzyhiibfxhvxp0s6pijfy1612ah64qgli5p4pwqfdc76f7rnj";
   };
 
   # Patches needed because of particularities of nix or the way this is packaged.
