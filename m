From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyff: 1.12.0 -> 1.13.0
Date: Wed, 30 Dec 2026 22:57:28 +0000
Message-ID: <609598.patch.a3bb047895c4@nixpkgs.nixlore.dev>
In-Reply-To: <609598@nixpkgs.nixlore.dev>
References: <609598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609598/commits/a3bb047895c45c7cacbaf41b58b299c466072965
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dyff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dy/dyff/package.nix b/pkgs/by-name/dy/dyff/package.nix
index 6ae1214b2676..cf5e36789b78 100644
--- a/pkgs/by-name/dy/dyff/package.nix
+++ b/pkgs/by-name/dy/dyff/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dyff";
-  version = "1.12.0";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "homeport";
     repo = "dyff";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-4d6FP6k1atqCRw4rB1l1N9x8G1MFJiNCfyun85KY4FI=";
+    sha256 = "sha256-cmPy9VTNukSzv3q+2DP1uWpTOIE58TRgUaDkTwIhw4A=";
   };
 
-  vendorHash = "sha256-NJ/ekcYUT2DUdQygg41tnPRMWtZwNGrZDxbsp2tih9w=";
+  vendorHash = "sha256-8SUsdmY2qltZeFDPV/Tw4ryu0fqy2s935EkzoZbWb30=";
 
   subPackages = [
     "cmd/dyff"
