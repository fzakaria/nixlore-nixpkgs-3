From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] mold-unwrapped: update description
Date: Thu, 31 Dec 2026 13:01:34 +0000
Message-ID: <609808.patch.a539454e632c@nixpkgs.nixlore.dev>
In-Reply-To: <609808@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808/commits/a539454e632c293a75a52ccbd538cc6f4ce624ba
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index 258722e672e7..c7af12fb82fb 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -126,7 +126,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
-    description = "A high-performance ELF linker, rewritten in Rust";
+    description = "High-performance linker for ELF, Mach-O, and PE/COFF";
     longDescription = ''
       mold is a high-performance drop-in replacement for existing Unix linkers,
       designed to speed up builds.
