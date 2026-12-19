From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rbw: 1.21.0 -> 1.24.0
Date: Sat, 19 Dec 2026 13:16:25 +0000
Message-ID: <604652.patch.92004fe43e9b@nixpkgs.nixlore.dev>
In-Reply-To: <604652@nixpkgs.nixlore.dev>
References: <604652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604652/commits/92004fe43e9b21cca9da434fe4fa1737335c8516
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TimotheFCN/rbw-ng/blob/1.24.0/CHANGELOG.md
---
 pkgs/by-name/rb/rbw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 269ee13429fc..afafdd23f324 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -21,16 +21,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rbw";
-  version = "1.21.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "TimotheFCN";
     repo = "rbw-ng";
     rev = finalAttrs.version;
-    hash = "sha256-uGYngn/rN7v9E+5qMy0PYNg07tC1sjwdc9Nocms2B/s=";
+    hash = "sha256-V02VG6ioGuhcaARVEcTLAjRQVFRg1NjfcXsDlSFRJy4=";
   };
 
-  cargoHash = "sha256-JGCk6GBlDjwhBtsGjTE+W+2wvMr2goHZwKH1qc1+ZuM=";
+  cargoHash = "sha256-39gOS9oWdeWTjmAS5SgVDFbADpmRYvTrnnwZsFdn2zw=";
 
   nativeBuildInputs = [
     installShellFiles
