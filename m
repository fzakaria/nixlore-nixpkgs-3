From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] platformio-fhs: remove unnecessary input
Date: Tue, 09 Jan 2018 23:43:20 +0000
Message-ID: <33677.patch.f5bdb4593cbb@nixpkgs.nixlore.dev>
In-Reply-To: <33677@nixpkgs.nixlore.dev>
References: <33677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33677/commits/f5bdb4593cbbbfc32f5ace1e2e4c669beef03a74
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/arduino/platformio/chrootenv.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/arduino/platformio/chrootenv.nix b/pkgs/development/arduino/platformio/chrootenv.nix
index 0ac37bf873f7..69182c3aa0d8 100644
--- a/pkgs/development/arduino/platformio/chrootenv.nix
+++ b/pkgs/development/arduino/platformio/chrootenv.nix
@@ -1,5 +1,4 @@
 { stdenv, lib, buildFHSUserEnv
-, platformio
 }:
 let
   pio-pkgs = pkgs: (with pkgs;
