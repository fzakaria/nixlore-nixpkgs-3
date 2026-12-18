From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snappymail: 3.2.1 -> 3.3.3
Date: Fri, 18 Dec 2026 16:47:05 +0000
Message-ID: <604301.patch.07543550e95b@nixpkgs.nixlore.dev>
In-Reply-To: <604301@nixpkgs.nixlore.dev>
References: <604301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604301/commits/07543550e95bb2183252a418a61cbfd00f651f2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappymail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snappymail/package.nix b/pkgs/by-name/sn/snappymail/package.nix
index 1b032b6d8a53..8dd5557cc8d1 100644
--- a/pkgs/by-name/sn/snappymail/package.nix
+++ b/pkgs/by-name/sn/snappymail/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "snappymail";
-  version = "3.2.1";
+  version = "3.3.3";
 
   src = fetchurl {
     url = "https://github.com/the-djmaze/snappymail/releases/download/v${version}/snappymail-${version}.tar.gz";
-    sha256 = "sha256-P5UCeCJpeftyzAGETNmKJk5+xg9yyMiJaVM71gosdu4=";
+    sha256 = "sha256-/JRIAFDj2KTepJEVYURKCcqIHxekblJ/p1/4MCF6uI0=";
   };
 
   sourceRoot = "snappymail";
