From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-bin: 2.2.2 -> 2.2.3
Date: Wed, 23 Dec 2026 15:43:03 +0000
Message-ID: <606523.patch.3dce6e23e635@nixpkgs.nixlore.dev>
In-Reply-To: <606523@nixpkgs.nixlore.dev>
References: <606523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606523/commits/3dce6e23e63540a843aa8a41fccf5e765a05447d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault-bin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/vault-bin/package.nix b/pkgs/by-name/va/vault-bin/package.nix
index bc489d62a810..3c21c838c73e 100644
--- a/pkgs/by-name/va/vault-bin/package.nix
+++ b/pkgs/by-name/va/vault-bin/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vault-bin";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src =
     let
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-uV7scV/uXZTa1e2R2XTManncl2iHXeRoic0eL1KkCF4=";
-        aarch64-linux = "sha256-zDVVc88PuqG2KatYb8gaqqn88q0fUiq1ml0oYhPZMR8=";
-        i686-linux = "sha256-Ul3SxXYCWe69+v+GKoK6Cj2A9LikfWL9dwfmpe8aFyw=";
-        aarch64-darwin = "sha256-9bk5pP8trtQXBDEPS3Xcm9KNH+/QXYRh/KuhniJyaQk=";
+        x86_64-linux = "sha256-MmkZx9UctAgVJTzYx9JewP9BzSx6HzJScV6mdKXUvGQ=";
+        aarch64-linux = "sha256-porHUMDUlzG5eojf+ab63JEyxN1H2du9IKnK2X//RAg=";
+        i686-linux = "sha256-H15d68dg4Ifr2Rdx2w4+9qhj5Kthed8ehmjB/yTDrbY=";
+        aarch64-darwin = "sha256-KpfnHBkkxIaSq62itrqAVbn7jj5JG9hDEHEfGMV1OgQ=";
       };
     in
     fetchzip {
