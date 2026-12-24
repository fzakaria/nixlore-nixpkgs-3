From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickjs-ng: 0.18.0 -> 0.19.0
Date: Thu, 24 Dec 2026 02:43:07 +0000
Message-ID: <606753.patch.42c89cc05a54@nixpkgs.nixlore.dev>
In-Reply-To: <606753@nixpkgs.nixlore.dev>
References: <606753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606753/commits/42c89cc05a5493506089c249d09e38806c2c3edc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickjs-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quickjs-ng/package.nix b/pkgs/by-name/qu/quickjs-ng/package.nix
index 223476f454f4..2d788015653a 100644
--- a/pkgs/by-name/qu/quickjs-ng/package.nix
+++ b/pkgs/by-name/qu/quickjs-ng/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quickjs-ng";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "quickjs-ng";
     repo = "quickjs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QRXB2TueNulfb451iCyumAdmewYRBdQwTlmIzETdPZY=";
+    hash = "sha256-3zmao8nNGdaW0NOoVS8LzKQgxd0bth9B+6L0vPoKkEU=";
   };
 
   outputs = [
