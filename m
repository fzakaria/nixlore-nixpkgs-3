From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amiberry: 8.5.0 -> 8.6.0
Date: Sat, 19 Dec 2026 00:21:05 +0000
Message-ID: <604458.patch.72a873d3b6a2@nixpkgs.nixlore.dev>
In-Reply-To: <604458@nixpkgs.nixlore.dev>
References: <604458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604458/commits/72a873d3b6a24f1ed31bb9b91718e904e32aacf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amiberry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index f69dda8a63ac..b042058073f0 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amiberry";
-  version = "8.5.0";
+  version = "8.6.0";
 
   src = fetchFromGitHub {
     owner = "BlitterStudio";
     repo = "amiberry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lYkscGoSVgiZbVwvoR0hXpKbnfRloiKL0NGhnD5NItU=";
+    hash = "sha256-ebprWHk21ixBtZYPpb9jQJyzNTUDjeNXCBxE1zwkwbU=";
   };
 
   nativeBuildInputs = [
