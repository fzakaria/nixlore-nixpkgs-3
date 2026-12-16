From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crc32c: change to sri hash
Date: Wed, 16 Dec 2026 18:13:28 +0000
Message-ID: <603318.patch.ad500c96e1ff@nixpkgs.nixlore.dev>
In-Reply-To: <603318@nixpkgs.nixlore.dev>
References: <603318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603318/commits/ad500c96e1ff3e9d5d38d740d78a4cc190827404
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crc32c/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crc32c/package.nix b/pkgs/by-name/cr/crc32c/package.nix
index e34105895448..9ce129241719 100644
--- a/pkgs/by-name/cr/crc32c/package.nix
+++ b/pkgs/by-name/cr/crc32c/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "crc32c";
     tag = finalAttrs.version;
-    sha256 = "0c383p7vkfq9rblww6mqxz8sygycyl27rr0j3bzb8l8ga71710ii";
+    hash = "sha256-MYJwwlEPUbT+GhLkfAT1zD+v0e+4Gs7pygm7uc8daDA=";
     fetchSubmodules = true;
   };
 
