From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] julia_113-bin: 1.13.4 -> 1.13.6
Date: Fri, 11 Dec 2026 12:21:07 +0000
Message-ID: <600766.patch.07d3bd0e9a98@nixpkgs.nixlore.dev>
In-Reply-To: <600766@nixpkgs.nixlore.dev>
References: <600766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600766/commits/07d3bd0e9a9860da252004acf9c823e608f57abb
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 50aa8333538a..3adf47bd6c14 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -66,11 +66,11 @@ in
   );
   julia_113-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
-      version = "1.13.4";
+      version = "1.13.6";
       sha256 = {
-        x86_64-linux = "0c21xka08bakf4nhcjagsahlh3js2bbn856laz6wryli7gqmh5ng";
-        aarch64-linux = "1rad4x05xmb6v39fxxail2mxviby4snf9w2zr78fr8a93sslr0fi";
-        aarch64-darwin = "1zm8p63k5s85rh4rcd30hm53cjs89vxfx1x9cakvkbfb7scs2n4f";
+        x86_64-linux = "0kbrigqhlasvcwv7vgx0i785fgb15l8idhj6y8x62d3zs49334jw";
+        aarch64-linux = "154fnb6v01rf5812nwdqg7qcg6paj6fh0ch3dq9d5sgw9phdjh7l";
+        aarch64-darwin = "1y6hhz1gzwqf3dyj0xmpjndcgh3l1177j8zakgbiycf9c71fv2jm";
       };
     }) { }
   );
