From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djvulibre: add {lib, man} outputs
Date: Sun, 29 Sep 2019 23:58:42 +0000
Message-ID: <70040.patch.66a80e64fc63@nixpkgs.nixlore.dev>
In-Reply-To: <70040@nixpkgs.nixlore.dev>
References: <70040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70040/commits/66a80e64fc63f16c782f0916c56d38bac6373f35
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djvulibre/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dj/djvulibre/package.nix b/pkgs/by-name/dj/djvulibre/package.nix
index 584ede1831fb..5884c5ebecf9 100644
--- a/pkgs/by-name/dj/djvulibre/package.nix
+++ b/pkgs/by-name/dj/djvulibre/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "1p1fiygq9ny8aimwc4vxwjc6k9ykgdsq1sq06slfbzalfvm0kl7w";
   };
 
-  outputs = [ "bin" "dev" "out" ];
+  outputs = [ "bin" "out" "dev" "lib" "man" ];
 
   strictDeps = true;
   nativeBuildInputs = [
