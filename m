From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-npu-driver: add ryan4yin as maintainer
Date: Sat, 19 Dec 2026 13:01:01 +0000
Message-ID: <604644.patch.5fb41df04333@nixpkgs.nixlore.dev>
In-Reply-To: <604644@nixpkgs.nixlore.dev>
References: <604644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604644/commits/5fb41df04333e97119cc2be5e9e928bffa9bea35
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-npu-driver/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index 0a7a0935d6a2..238be85a533f 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -72,6 +72,9 @@ stdenv.mkDerivation rec {
     description = "Intel NPU (Neural Processing Unit) Standalone Driver";
     platforms = [ "x86_64-linux" ];
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pseudocc ];
+    maintainers = with lib.maintainers; [
+      pseudocc
+      ryan4yin
+    ];
   };
 }
