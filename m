From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] muse: remove unnecessary dependencies
Date: Sun, 24 Jun 2018 23:40:41 +0000
Message-ID: <42544.patch.3939635ee838@nixpkgs.nixlore.dev>
In-Reply-To: <42544@nixpkgs.nixlore.dev>
References: <42544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42544/commits/3939635ee838191a4425e1a1afbb00079fa4a403
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-builds and works just fine without listing these
---
 pkgs/applications/audio/muse/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
index 472c258e0d75..e3426b189926 100644
--- a/pkgs/applications/audio/muse/default.nix
+++ b/pkgs/applications/audio/muse/default.nix
@@ -42,8 +42,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libjack2
-    qt5.qtbase
-    qt5.qtx11extras
     qt5.qtsvg
     qt5.qttools
     cmake
