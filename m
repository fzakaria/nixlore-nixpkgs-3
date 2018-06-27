From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dolphinEmuMaster: 2018-06-27 -> 2018-06-29
Date: Wed, 27 Jun 2018 23:35:03 +0000
Message-ID: <42686.patch.9de9466745f9@nixpkgs.nixlore.dev>
In-Reply-To: <42686@nixpkgs.nixlore.dev>
References: <42686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42686/commits/9de9466745f9344bb921ad63c40f2387bfa0f152
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dolphin-emu/master.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 2d7fdab0cea4..d6f9313ffb90 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -31,13 +31,13 @@ let
   };
 in stdenv.mkDerivation rec {
   name = "dolphin-emu-${version}";
-  version = "2018-06-27";
+  version = "2018-06-29";
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
-    rev = "52dd41fa95649ede0ff0af2a3d173e541339986f";
-    sha256 = "1dvdbdk0nj5yymhmwmrj9850dar25zvxzlrk9kq5c5hsk1li16zz";
+    rev = "3eef8145d2206ea16fd074c8cd4318a3692d95e1";
+    sha256 = "1mxg3rfdnv4mxmqgk2pkmg71fqk0iyr2b0z18cx0izpfycvz937p";
   };
 
   enableParallelBuilding = true;
