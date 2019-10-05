From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] sage: 9.0.beta0 -> 9.0.beta1
Date: Sat, 05 Oct 2019 16:12:08 +0000
Message-ID: <70474.patch.720f72eaf3e2@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474/commits/720f72eaf3e25c92cc2b5822508082ad6a7a807f
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage-src.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index d47b78081444..8bd0c3bc5443 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -10,14 +10,14 @@
 # all get the same sources with the same patches applied.
 
 stdenv.mkDerivation rec {
-  version = "9.0.beta0";
+  version = "9.0.beta1";
   pname = "sage-src";
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "sage";
     rev = version;
-    sha256 = "0fjqhdi9mzq5qwnm9p1gg2fsc8m1nrpdkixq8wafjyfxj13bpbxj";
+    sha256 = "00ianmigi4pz3kn63jr1glzi0xh880p7r6hkd58dsw4l43h0hizk";
   };
 
   # Patches needed because of particularities of nix or the way this is packaged.
