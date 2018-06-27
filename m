From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dolphinEmuMaster: 2018-07-01 -> 2018-07-02
Date: Wed, 27 Jun 2018 23:35:06 +0000
Message-ID: <42686.patch.a0dfbdcf982b@nixpkgs.nixlore.dev>
In-Reply-To: <42686@nixpkgs.nixlore.dev>
References: <42686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42686/commits/a0dfbdcf982bb7b611793870beb3d6ea72d76b11
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dolphin-emu/master.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 94e528cec2f0..6959177b3c9d 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -20,13 +20,13 @@ let
   };
 in stdenv.mkDerivation rec {
   name = "dolphin-emu-${version}";
-  version = "2018-07-01";
+  version = "2018-07-02";
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
-    rev = "f5730e1636458db654b62e60a7ec4ad5f85686ba";
-    sha256 = "0z0i93rb5r00b09rgqvklf3135w3vydwvvm1xn42vshngb8387kx";
+    rev = "87c5d00e2085090e51c1d44e4fd271437123c722";
+    sha256 = "04f0my5k1vrj3pcg07m6wy4in4cs95db8367bp7zkraparmj1mjk";
   };
 
   enableParallelBuilding = true;
