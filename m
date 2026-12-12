From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime_36: 36.0.23 -> 36.0.25
Date: Sat, 12 Dec 2026 22:29:09 +0000
Message-ID: <601556.patch.27346cd28442@nixpkgs.nixlore.dev>
In-Reply-To: <601556@nixpkgs.nixlore.dev>
References: <601556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601556/commits/27346cd284424781800864f8adc9b6418cca63c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 53d225ae6f25..bbda99391bf4 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -19,9 +19,9 @@
 let
   sources = {
     lts-36 = {
-      version = "36.0.23";
-      hash = "sha256-OLZi2p67aLYw8lLajzR/vmBZ/Y+Z+jGkvpZE0GBqs6g=";
-      cargoHash = "sha256-+sDjlI1XHWrXZw50B11Y4A2bJwFCgFMgnCh26i5Jpfg=";
+      version = "36.0.25";
+      hash = "sha256-vg9s5PjoyBMUEtCfi7FGz8TC1KHuiCNqxxKUeZE301s=";
+      cargoHash = "sha256-1S6sOCpK25irSYtTRJCyRQRmzmh0qf6BN3f01n1w/7w=";
     };
     lts-48 = {
       version = "48.0.11";
