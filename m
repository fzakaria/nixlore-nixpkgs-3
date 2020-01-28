From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add myself as maintainer
Date: Tue, 28 Jan 2020 15:06:06 +0000
Message-ID: <78712.patch.33ba5579a293@nixpkgs.nixlore.dev>
In-Reply-To: <78712@nixpkgs.nixlore.dev>
References: <78712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78712/commits/33ba5579a29357c5e540a86f6e209eaa571130d2
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc-arm-bin/9/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc-arm-bin/9/default.nix b/pkgs/development/compilers/gcc-arm-bin/9/default.nix
index 5426fdb1aad1..1002b4097138 100644
--- a/pkgs/development/compilers/gcc-arm-bin/9/default.nix
+++ b/pkgs/development/compilers/gcc-arm-bin/9/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     description = "Pre-built GNU toolchain for ARM Cortex-A processors";
     homepage = "https://developer.arm.com/open-source/gnu-toolchain/gnu-a";
     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
-    maintainers = with maintainers; [  ];
+    maintainers = with maintainers; [ wamserma ];
     platforms = [ "x86_64-linux" "aarch64-linux" ];
   };
 }
