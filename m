From: "Lilith" <liv@benstem.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-path-of-building: 0.3.6 -> 0.3.7 Changelog: https://github.com/meehl/rusty-path-of-building/releases/tag/v0.3.7
Date: Mon, 14 Dec 2026 15:01:00 +0000
Message-ID: <602351.patch.e93eb5d63945@nixpkgs.nixlore.dev>
In-Reply-To: <602351@nixpkgs.nixlore.dev>
References: <602351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602351/commits/e93eb5d63945ab2e34264b6d1e44481a7a143f45
X-GitHub-Login: firelilith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-path-of-building/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index 682ed5a231c5..01efd264c8d4 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -20,16 +20,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusty-path-of-building";
-  version = "0.3.6";
+  version = "0.3.7";
 
   src = fetchFromGitHub {
     owner = "meehl";
     repo = "rusty-path-of-building";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g2dKUFE/MtkdopelWEZCtHMFKPGewiyL/B93lpyn7Hw=";
+    hash = "sha256-lBFymtahWazHeVYte3E9UOjNvTew9zdLXc6huSPXDak=";
   };
 
-  cargoHash = "sha256-5iqTH2trYH+w+ZuQOQ8ntSRP8SCnFts5YazwzJV2fUs=";
+  cargoHash = "sha256-+h0FYTstWDLrlWYatFo3y+owJhUObDTA14IAWwrj2s8=";
 
   nativeBuildInputs = [
     pkg-config
