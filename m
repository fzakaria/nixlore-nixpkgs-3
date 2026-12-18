From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] libsnark: use 0 as unstable prefix instead of date
Date: Fri, 18 Dec 2026 23:03:20 +0000
Message-ID: <604439.patch.28c7a6a38069@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/28c7a6a38069d859b05d51eb05876bf84fea5af3
X-GitHub-Login: Merded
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
