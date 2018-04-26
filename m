From: "Sergej Leibenzon" <sleiben@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libuv: 1.20.0 -> 1.20.2
Date: Thu, 26 Apr 2018 15:57:31 +0000
Message-ID: <39564.patch.c53c7a02fe68@nixpkgs.nixlore.dev>
In-Reply-To: <39564@nixpkgs.nixlore.dev>
References: <39564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39564/commits/c53c7a02fe68eb1bd92b3ec73cf9370e42e1b794
X-GitHub-Login: SergeL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index e6b29a6c36be..ed4397c88f0d 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -2,14 +2,14 @@
 , ApplicationServices, CoreServices }:
 
 stdenv.mkDerivation rec {
-  version = "1.20.0";
+  version = "1.20.2";
   name = "libuv-${version}";
 
   src = fetchFromGitHub {
     owner = "libuv";
     repo = "libuv";
     rev = "v${version}";
-    sha256 = "0bjxny5bjl0qy978i9n2b96vd72h9dd7ghylvhfsi1aqfwc0s1qz";
+    sha256 = "14zlf59fr03v684ryapc57r9nfrznyk5xvcd59q04rb435ibib48";
   };
 
   postPatch = let
