From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlcipher: 4.21.0 -> 4.22.0
Date: Wed, 16 Dec 2026 02:59:42 +0000
Message-ID: <603039.patch.2576a1882bff@nixpkgs.nixlore.dev>
In-Reply-To: <603039@nixpkgs.nixlore.dev>
References: <603039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603039/commits/2576a1882bffbb20fadf37a7167a9674969546de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlcipher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
index 0e668cdf1bf6..cf287ec9ce39 100644
--- a/pkgs/by-name/sq/sqlcipher/package.nix
+++ b/pkgs/by-name/sq/sqlcipher/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlcipher";
-  version = "4.21.0";
+  version = "4.22.0";
 
   src = fetchFromGitHub {
     owner = "sqlcipher";
     repo = "sqlcipher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5UPj4v3xNFapi2GI1GQCFNEBAtGY3h+lbEySum0RH7E=";
+    hash = "sha256-R1Rl5XnCpxSD1uS1NrqFp6VMaOAGZrokMLR5QbrZlqU=";
   };
 
   nativeBuildInputs = [
