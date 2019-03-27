From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] !fixup
Date: Wed, 27 Mar 2019 16:42:54 +0000
Message-ID: <58445.patch.b3033e5a0dd0@nixpkgs.nixlore.dev>
In-Reply-To: <58445@nixpkgs.nixlore.dev>
References: <58445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58445/commits/b3033e5a0dd03f3c14ef752d22e5cd0636f57591
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/parastoo-fonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/parastoo-fonts/default.nix b/pkgs/data/fonts/parastoo-fonts/default.nix
index bc53493b1cae..00f03b53078e 100644
--- a/pkgs/data/fonts/parastoo-fonts/default.nix
+++ b/pkgs/data/fonts/parastoo-fonts/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "parastoo-fonts";
+  pname = "parastoo-fonts";
   version = "1.0.0-alpha5";
 
   src = fetchFromGitHub {
