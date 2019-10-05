From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] sage: 9.0.beta1 -> 9.0.beta2
Date: Sat, 05 Oct 2019 16:12:09 +0000
Message-ID: <70474.patch.8d4ef4a2fa2d@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474/commits/8d4ef4a2fa2dceb22262effc1b06bffd7fbf2716
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage-src.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index 8bd0c3bc5443..171d50dfd02c 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -10,14 +10,14 @@
 # all get the same sources with the same patches applied.
 
 stdenv.mkDerivation rec {
-  version = "9.0.beta1";
+  version = "9.0.beta2";
   pname = "sage-src";
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "sage";
     rev = version;
-    sha256 = "00ianmigi4pz3kn63jr1glzi0xh880p7r6hkd58dsw4l43h0hizk";
+    sha256 = "1icgnx2w26lvaw47bfzs99vczjpg4v4pmh5yvbb1x8f0cxnlcfgg";
   };
 
   # Patches needed because of particularities of nix or the way this is packaged.
