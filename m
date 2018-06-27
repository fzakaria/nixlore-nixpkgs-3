From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dolphinEmuMaster: 2018-06-30 -> 2018-07-01
Date: Wed, 27 Jun 2018 23:35:05 +0000
Message-ID: <42686.patch.ce209b28145f@nixpkgs.nixlore.dev>
In-Reply-To: <42686@nixpkgs.nixlore.dev>
References: <42686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42686/commits/ce209b28145fb287ad35f8006e4648668f6219f7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dolphin-emu/master.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index bababf524d62..94e528cec2f0 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -20,13 +20,13 @@ let
   };
 in stdenv.mkDerivation rec {
   name = "dolphin-emu-${version}";
-  version = "2018-06-30";
+  version = "2018-07-01";
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
-    rev = "e22c5333ab50c3e84774ce831eaeba48bcea5901";
-    sha256 = "13d438q2qk7s4ad1zn58gfpr075iary3qbf5i1pia7mxa8nvjhvq";
+    rev = "f5730e1636458db654b62e60a7ec4ad5f85686ba";
+    sha256 = "0z0i93rb5r00b09rgqvklf3135w3vydwvvm1xn42vshngb8387kx";
   };
 
   enableParallelBuilding = true;
