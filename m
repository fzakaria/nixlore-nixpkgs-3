From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] unar: 1.10.8-unstable-2026-12-11 -> 1.10.8-unstable-2026-12-15
Date: Thu, 05 Nov 2026 21:31:16 +0000
Message-ID: <583792.patch.c931b4b589f7@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/c931b4b589f7937d90c93f137f4d4c786b65e4d9
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unar/package.nix b/pkgs/by-name/un/unar/package.nix
index 6afb5ba9ff11..0628b7074020 100644
--- a/pkgs/by-name/un/unar/package.nix
+++ b/pkgs/by-name/un/unar/package.nix
@@ -14,7 +14,7 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "unar";
-  version = "1.10.8-unstable-2026-12-11";
+  version = "1.10.8-unstable-2026-12-15";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,8 +22,8 @@ clangStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "MacPaw";
     repo = "XADMaster";
-    rev = "347adbcb3bd1936280afd99bc33d18e6bfe4837c";
-    hash = "sha256-bpKsVakFVdss1MB0kjx/L1lBZrqZJHLQccx0X1twQng=";
+    rev = "2e41cd0e1f656393faf00c644ec5e296d2c432fd";
+    hash = "sha256-UeMuyWAyUpStG4KFEY/7lsZjnpLf1v8PrYX4hVaDues=";
   };
 
   postPatch = ''
