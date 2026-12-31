From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/74] libatomic_ops: 7.10.0 -> 7.10.2
Date: Thu, 31 Dec 2026 04:00:06 +0000
Message-ID: <609704.patch.ba8042569bee@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/ba8042569bee98420f1f44f4431ff3a5a5f6dab7
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libatomic_ops/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libatomic_ops/package.nix b/pkgs/by-name/li/libatomic_ops/package.nix
index b871fa2fdd84..5a6ae9d09855 100644
--- a/pkgs/by-name/li/libatomic_ops/package.nix
+++ b/pkgs/by-name/li/libatomic_ops/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libatomic_ops";
-  version = "7.10.0";
+  version = "7.10.2";
 
   src = fetchurl {
     urls = [
       "http://www.ivmaisoft.com/_bin/atomic_ops/libatomic_ops-${finalAttrs.version}.tar.gz"
       "https://github.com/ivmai/libatomic_ops/releases/download/v${finalAttrs.version}/libatomic_ops-${finalAttrs.version}.tar.gz"
     ];
-    sha256 = "sha256-DbPr/3VdsXD2XnSmTsRRGBLp7jGFwjLu/+rNJ0GQ37A=";
+    sha256 = "sha256-9C8H5uvprhDTa6I0v6IzyfjUb1SwKYlW7jc7Qrqqxug=";
   };
 
   outputs = [
