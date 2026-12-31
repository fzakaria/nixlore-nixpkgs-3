From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] magic-vlsi: 8.3.715 -> 8.3.722
Date: Thu, 31 Dec 2026 19:51:41 +0000
Message-ID: <609932.patch.437f15acc8d0@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/437f15acc8d0b58eb41fa09f8eb76c4f769ace2c
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 45c4a91351a8..50dfd592e397 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-vlsi";
-  version = "8.3.715";
+  version = "8.3.722";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = finalAttrs.version;
-    hash = "sha256-Op8hwCuvsqzz5OtIJWTjqBsMmHGhWeCTeCcJjFjAAxo=";
+    hash = "sha256-Fxwuh7TJCtUjIcE3jv6aW5KjksgroltoyeuA3RfaH7c=";
   };
 
   hardeningDisable = [ "fortify" ];
