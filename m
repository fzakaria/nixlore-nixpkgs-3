From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/misc/emulators/stella/default.nix
Date: Tue, 07 Apr 2020 14:30:20 +0000
Message-ID: <84611.patch.52a2005e7c58@nixpkgs.nixlore.dev>
In-Reply-To: <84611@nixpkgs.nixlore.dev>
References: <84611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84611/commits/52a2005e7c58ac408a6c065fc71bde0e5fa623c6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/misc/emulators/stella/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/stella/default.nix b/pkgs/misc/emulators/stella/default.nix
index 8cc79ea0938a..72dc48c1f4d0 100644
--- a/pkgs/misc/emulators/stella/default.nix
+++ b/pkgs/misc/emulators/stella/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ SDL2 ];
   
-  enableParallelBuild = true;
+  enableParallelBuilding = true;
 
   meta = {
     description = "An open-source Atari 2600 VCS emulator";
