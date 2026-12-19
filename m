From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-compute-runtime: 26.40.40196.8 -> 26.44.40734.8
Date: Sat, 19 Dec 2026 12:39:12 +0000
Message-ID: <604630.patch.5fbac496ec36@nixpkgs.nixlore.dev>
In-Reply-To: <604630@nixpkgs.nixlore.dev>
References: <604630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604630/commits/5fbac496ec3689ee3292277033fb7abd0b2be7ab
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/intel/compute-runtime/releases/tag/26.44.40734.8

Assisted-by: DeepSeek Harness (Muse-Glimmer-1.5-30B-Q4_K-vision)
---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index 6f4e1f691451..09d7147aeb87 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-compute-runtime";
-  version = "26.40.40196.8";
+  version = "26.44.40734.8";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     tag = finalAttrs.version;
-    hash = "sha256-Xzx0ayQHHo5JcokmTyWdcqTFI0nw985sl6Rq+8ouRQA=";
+    hash = "sha256-dRjVl0Wh/wBvUOt9YRb7xx/WIDJZSrB8ygZpsidu6Ys=";
   };
 
   nativeBuildInputs = [
