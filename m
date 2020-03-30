From: "marius david" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citra: update to 2020-03-28
Date: Mon, 30 Mar 2020 09:02:17 +0000
Message-ID: <83758.patch.3f438290948d@nixpkgs.nixlore.dev>
In-Reply-To: <83758@nixpkgs.nixlore.dev>
References: <83758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83758/commits/3f438290948dc87fa5c99589d978071f5d4d9030
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index ca6ad37b5aae..129e6d08c9f3 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "citra";
-  version = "2019-10-05";
+  version = "2020-03-28";
 
   # Submodules
   src = fetchgit {
     url = "https://github.com/citra-emu/citra";
-    rev = "35690e3ac7a340d941d3bf56080cf5aa6187c5c3";
-    sha256 = "11a4mdjabn3qrh0nn4pjl5fxs9nhf1k27wd486csfx88q2q9jvq8";
+    rev = "a6ee1bf913abca29b5794adba8108af285d38925";
+    sha256 = "1wibb1myj8fzkfbfvmwp1c75j3im32n0zyj2q8dk6j5xwynxiijd";
   };
 
   enableParallelBuilding = true;
