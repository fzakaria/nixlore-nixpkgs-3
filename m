From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.blosc2: 4.16.0 -> 4.17.0
Date: Sun, 22 Nov 2026 13:13:24 +0000
Message-ID: <591727.patch.f9340eba4ad2@nixpkgs.nixlore.dev>
In-Reply-To: <591727@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727/commits/f9340eba4ad216dca4f017f45e3b51cf2fcb580a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Opus 5)
---
 pkgs/development/python-modules/blosc2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index 8d1c4174eccf..60056bf2a330 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -51,12 +51,12 @@
 let
   yyjsonRev = "8b4a38dc994a110abaec8a400615567bd996105f";
   sleefRev = "7623d6cfa2712462880fa63a4d0f0b5f775d1a83";
-  miniexprRev = "daa302b748381fe8ddd7e77681757f34e9b071d9";
+  miniexprRev = "64e5d180904f87513cead89cbb15bff09d065cab";
   tinyccRev = "ffbb8ebff5586b89f545826142a911a932b95315";
 in
 buildPythonPackage rec {
   pname = "blosc2";
-  version = "4.16.0";
+  version = "4.17.0";
   pyproject = true;
 
   srcs = [
@@ -64,14 +64,14 @@ buildPythonPackage rec {
       owner = "Blosc";
       repo = "python-blosc2";
       tag = "v${version}";
-      hash = "sha256-VWv6X72+msqt4wlI+/dPIoClvf9mVcwBeTezk5ZbZ4w=";
+      hash = "sha256-j8LAKT2b/fsDH6Qt1T/nV33eXzFe12Knx5kbLuPnhIk=";
     })
     (fetchFromGitHub {
       name = "miniexpr";
       owner = "Blosc";
       repo = "miniexpr";
       rev = miniexprRev;
-      hash = "sha256-uDUbHJcT8NgPboUG1FiaTYg9w3yDQd9vgZwI3xpg5KY=";
+      hash = "sha256-U0NwsPeE/bR9FSuzfhXTAisFtAe1LPnVIceQGOLmjBY=";
     })
     (fetchFromGitHub {
       name = "sleef";
