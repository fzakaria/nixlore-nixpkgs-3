From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] opencorsairlink: fix version date
Date: Thu, 21 May 2026 14:28:51 +0000
Message-ID: <522675.patch.4f6146fea7a4@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/4f6146fea7a40d422e78785c8eeac2e4d9fc6f93
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hyperkineticnerd/OpenCorsairLink/commit/46dbf206e19a40d6de6bd73142ed93bdb26c5c1a was made at 2020-01-29
---
 pkgs/by-name/op/opencorsairlink/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencorsairlink/package.nix b/pkgs/by-name/op/opencorsairlink/package.nix
index 31a2720d74b8..3e5d64d6f47c 100644
--- a/pkgs/by-name/op/opencorsairlink/package.nix
+++ b/pkgs/by-name/op/opencorsairlink/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "OpenCorsairLink";
-  version = "0-unstable-2019-12-23";
+  version = "0-unstable-2020-01-29";
 
   buildInputs = [ libusb1 ];
   nativeBuildInputs = [ pkg-config ];
