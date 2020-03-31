From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/misc/emulators/atari800/default.nix
Date: Tue, 31 Mar 2020 02:25:47 +0000
Message-ID: <83821.patch.80c8e2ceca25@nixpkgs.nixlore.dev>
In-Reply-To: <83821@nixpkgs.nixlore.dev>
References: <83821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83821/commits/80c8e2ceca25ba75d9ac649aee54b04ce98aec59
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ryan Mulligan <ryan@ryantm.com>
---
 pkgs/misc/emulators/atari800/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/atari800/default.nix b/pkgs/misc/emulators/atari800/default.nix
index d08ab1bc29e5..9f6093016afd 100644
--- a/pkgs/misc/emulators/atari800/default.nix
+++ b/pkgs/misc/emulators/atari800/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec{
   ];
 
   meta = {
-    homepage = "http://atari800.github.io/";
+    homepage = "https://atari800.github.io/";
     description = "An Atari 8-bit emulator";
     longDescription = ''
       Atari800 is the emulator of Atari 8-bit computer systems and
