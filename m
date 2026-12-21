From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alps: 1.3.1 -> 1.4.2
Date: Mon, 21 Dec 2026 10:33:49 +0000
Message-ID: <605422.patch.3d2e44cb0d6b@nixpkgs.nixlore.dev>
In-Reply-To: <605422@nixpkgs.nixlore.dev>
References: <605422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605422/commits/3d2e44cb0d6b1b266c38a3c07753a0622ea38905
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221103349.IZuP5YD8S0__87c_1wtf-XLZ2AtWZLloldVMOYRi9eg@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/al/alps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alps/package.nix b/pkgs/by-name/al/alps/package.nix
index 8239d66a53ad..8a7fc94b0a80 100644
--- a/pkgs/by-name/al/alps/package.nix
+++ b/pkgs/by-name/al/alps/package.nix
@@ -9,14 +9,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "alps";
-  version = "1.3.1";
+  version = "1.4.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "migadu";
     repo = "alps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g5ErChOZnwFGFPuSVVjp8feOg7gwljt3Aq5lXPmSSGE=";
+    hash = "sha256-LQlujdU6mJA7y5wqYKX2s8KTul/PPagCWmLtuT81HbM=";
   };
 
   postPatch = ''
