From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.platforms: Add sparc64-linux to all
Date: Thu, 24 Dec 2026 00:00:18 +0000
Message-ID: <606710.patch.e5776111e4d7@nixpkgs.nixlore.dev>
In-Reply-To: <606710@nixpkgs.nixlore.dev>
References: <606710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606710/commits/e5776111e4d770f80583375790cf5d4dabee44a5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224000018.z7i1kXUY24mQfUQKyuaH6btsdHTCy2Uf_DfmIIxyjJg@z>

---
 lib/platforms/generate.nix   | 1 +
 lib/platforms/generated.json | 7 ++++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/platforms/generate.nix b/lib/platforms/generate.nix
index b4a95441c39e..449df3807ae1 100644
--- a/lib/platforms/generate.nix
+++ b/lib/platforms/generate.nix
@@ -63,6 +63,7 @@ let
     "riscv64-linux"
     "s390-linux"
     "s390x-linux"
+    "sparc64-linux"
 
     # MMIXware
     "mmix-mmixware"
diff --git a/lib/platforms/generated.json b/lib/platforms/generated.json
index fdd1007f1a89..b5dcf68450ca 100644
--- a/lib/platforms/generated.json
+++ b/lib/platforms/generated.json
@@ -68,6 +68,7 @@
     "riscv64-linux",
     "s390-linux",
     "s390x-linux",
+    "sparc64-linux",
     "mmix-mmixware",
     "aarch64-netbsd",
     "armv6l-netbsd",
@@ -143,6 +144,7 @@
     "powerpc64-linux",
     "s390-linux",
     "s390x-linux",
+    "sparc64-linux",
     "mmix-mmixware",
     "m68k-netbsd",
     "powerpc-netbsd",
@@ -217,6 +219,7 @@
     "riscv64-linux",
     "s390-linux",
     "s390x-linux",
+    "sparc64-linux",
     "armv5tel-linux",
     "armv6l-linux",
     "armv7a-linux",
@@ -263,7 +266,8 @@
     "riscv32-linux",
     "riscv64-linux",
     "s390-linux",
-    "s390x-linux"
+    "s390x-linux",
+    "sparc64-linux"
   ],
   "littleEndian": [
     "x86_64-linux",
@@ -454,6 +458,7 @@
     "riscv64-linux",
     "s390-linux",
     "s390x-linux",
+    "sparc64-linux",
     "aarch64-netbsd",
     "armv6l-netbsd",
     "armv7a-netbsd",
