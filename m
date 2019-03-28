From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] !fixup
Date: Thu, 28 Mar 2019 11:06:22 +0000
Message-ID: <58480.patch.076ed508afe1@nixpkgs.nixlore.dev>
In-Reply-To: <58480@nixpkgs.nixlore.dev>
References: <58480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58480/commits/076ed508afe1d0840064f06976157c5ac37ddaf0
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/sahel-fonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/sahel-fonts/default.nix b/pkgs/data/fonts/sahel-fonts/default.nix
index 2e6e854bb4d7..20545be3dcad 100644
--- a/pkgs/data/fonts/sahel-fonts/default.nix
+++ b/pkgs/data/fonts/sahel-fonts/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "sahel-fonts";
+  pname = "sahel-fonts";
   version = "1.0.0-alpha22";
 
   src = fetchFromGitHub {
