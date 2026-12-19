From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switchfin: 1.0.0 -> 1.0.1
Date: Sat, 19 Dec 2026 09:39:24 +0000
Message-ID: <604581.patch.d39547827f7c@nixpkgs.nixlore.dev>
In-Reply-To: <604581@nixpkgs.nixlore.dev>
References: <604581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604581/commits/d39547827f7cf9f144211ff91a941523e942f26b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchfin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switchfin/package.nix b/pkgs/by-name/sw/switchfin/package.nix
index 50aedfeea38a..b794fd4824e4 100644
--- a/pkgs/by-name/sw/switchfin/package.nix
+++ b/pkgs/by-name/sw/switchfin/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "switchfin";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "dragonflylee";
     repo = "switchfin";
     rev = finalAttrs.version;
-    hash = "sha256-mytAMifI6/61Fx5+3+uVBAz3vZJr0y3cUzvJaSj4GfM=";
+    hash = "sha256-JD0ZVCeH8IpZoKsJT1eoTRIbGRW8pENv8sFxzS6nX94=";
     fetchSubmodules = true;
   };
 
