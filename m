From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sngrep: 1.10.0 -> 1.10.1
Date: Mon, 28 Dec 2026 01:46:55 +0000
Message-ID: <608296.patch.8d5f61f918fb@nixpkgs.nixlore.dev>
In-Reply-To: <608296@nixpkgs.nixlore.dev>
References: <608296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608296/commits/8d5f61f918fbc33c3d6733ee56c81434a7c4f9e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sngrep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
index b83d69ee3395..931040009624 100644
--- a/pkgs/by-name/sn/sngrep/package.nix
+++ b/pkgs/by-name/sn/sngrep/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sngrep";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "irontec";
     repo = "sngrep";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gq/D3CyltuGhrKbG4JgxkyW3mXaggOBja5Kkq1VyFOI=";
+    hash = "sha256-0GEcTF/KAXWJ0C/GXsC30wJ9DZU2lSYXxqcfXf8fxd0=";
   };
 
   nativeBuildInputs = [
