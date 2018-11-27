From: "Scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fixed indentation
Date: Tue, 27 Nov 2018 12:51:10 +0000
Message-ID: <51110.patch.5f504c68184e@nixpkgs.nixlore.dev>
In-Reply-To: <51110@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110/commits/5f504c68184eac36e4ae0cc1d8525d37a69a09ec
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/mill/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index d42e3c214b6a..4c4978bb113e 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, jre }:
- stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "mill-${version}";
   version = "0.3.5";
 
