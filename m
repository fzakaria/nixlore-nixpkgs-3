From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbrf: fix version
Date: Sat, 19 Dec 2026 02:06:40 +0000
Message-ID: <604478.patch.d75a484b8b83@nixpkgs.nixlore.dev>
In-Reply-To: <604478@nixpkgs.nixlore.dev>
References: <604478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604478/commits/d75a484b8b831f18e33326bd45014b120dc6b1b2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbrf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbrf/package.nix b/pkgs/by-name/op/openbrf/package.nix
index cd881f745853..21fc2578ea7b 100644
--- a/pkgs/by-name/op/openbrf/package.nix
+++ b/pkgs/by-name/op/openbrf/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "openbrf";
-  version = "unstable-2016-01-09";
+  version = "0-unstable-2016-11-03";
 
   src = fetchFromGitHub {
     owner = "cfcohen";
