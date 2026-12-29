From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwapcaplet: 0.4.3 -> 0.4.4
Date: Tue, 29 Dec 2026 01:23:51 +0000
Message-ID: <608765.patch.a6887356e2a1@nixpkgs.nixlore.dev>
In-Reply-To: <608765@nixpkgs.nixlore.dev>
References: <608765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608765/commits/a6887356e2a199eeae30ff9343269599c018a70c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwapcaplet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwapcaplet/package.nix b/pkgs/by-name/li/libwapcaplet/package.nix
index 583db36daf59..50c67ece90a8 100644
--- a/pkgs/by-name/li/libwapcaplet/package.nix
+++ b/pkgs/by-name/li/libwapcaplet/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwapcaplet";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libwapcaplet-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-myqh3W1mRfjpkrNpf9vYfwwOHaVyH6VO0ptITRMWDFw=";
+    hash = "sha256-2cs1hVBMMGMmUiaRe9PBfUnxMUjnCfI2gQvufxM0a2E=";
   };
 
   buildInputs = [ netsurf-buildsystem ];
