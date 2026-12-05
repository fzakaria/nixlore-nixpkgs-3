From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popcorn-cli: 1.3.32 -> 1.3.35
Date: Sat, 05 Dec 2026 11:30:56 +0000
Message-ID: <597897.patch.0ab32c05c852@nixpkgs.nixlore.dev>
In-Reply-To: <597897@nixpkgs.nixlore.dev>
References: <597897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597897/commits/0ab32c05c8528c3aeb064ebb19a8eab78e4fe08a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popcorn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/popcorn-cli/package.nix b/pkgs/by-name/po/popcorn-cli/package.nix
index 7948b69aedd1..1c588e3dfa7f 100644
--- a/pkgs/by-name/po/popcorn-cli/package.nix
+++ b/pkgs/by-name/po/popcorn-cli/package.nix
@@ -12,13 +12,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "popcorn-cli";
-  version = "1.3.32";
+  version = "1.3.35";
 
   src = fetchFromGitHub {
     owner = "gpu-mode";
     repo = "popcorn-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QLUgr1e6ExK/uSTm0bz2ThAJZ9cxo9rYo+BgJ/cjS5o=";
+    hash = "sha256-7T5NIC2FUCIuzmK0P4uIxlPPRCUAYt2odSmzpIcG1mA=";
   };
 
   cargoHash = "sha256-hVmsLNBZLXP6fqc30Q6ZAVYlLTIJKWujNStuEPFDeYk=";
