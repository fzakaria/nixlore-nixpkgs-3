From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libsnark: use 0 as unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:14 +0000
Message-ID: <607829.patch.d8157b517635@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/d8157b51763530353d1b07901845f78d6d50d27a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsnark/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsnark/package.nix b/pkgs/by-name/li/libsnark/package.nix
index 319efa5e155b..7ee143889159 100644
--- a/pkgs/by-name/li/libsnark/package.nix
+++ b/pkgs/by-name/li/libsnark/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "libsnark";
-  version = "20140603-unstable-2024-02-23";
+  version = "0-unstable-2024-02-23";
 
   nativeBuildInputs = [
     cmake
