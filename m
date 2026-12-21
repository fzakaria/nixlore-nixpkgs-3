From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerstation: 0.10.2 -> 0.10.3
Date: Mon, 21 Dec 2026 19:47:57 +0000
Message-ID: <605674.patch.8cb294c42e88@nixpkgs.nixlore.dev>
In-Reply-To: <605674@nixpkgs.nixlore.dev>
References: <605674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605674/commits/8cb294c42e88ea419870e58ade59b721f66d5a90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerstation/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/powerstation/package.nix b/pkgs/by-name/po/powerstation/package.nix
index c362b67df00a..25a93ab85613 100644
--- a/pkgs/by-name/po/powerstation/package.nix
+++ b/pkgs/by-name/po/powerstation/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "powerstation";
-  version = "0.10.2";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "ShadowBlip";
     repo = "PowerStation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s+AWQKF4oij3vyniUcljy90vK1ccJhZINJofPatvDMs=";
+    hash = "sha256-qNYZHvYrXIzLHlbaLp/LdFodf2/6wj/1qsc0lcl0xRQ=";
   };
 
-  cargoHash = "sha256-uFwP5sRnL8V5myJjgbTZWnnUDRI7KvS0DeZm+hWOYz4=";
+  cargoHash = "sha256-RnjjVshq0QKSx/FuL5X6qMCPEwqMKlflSSN3p0Nh4TI=";
 
   nativeBuildInputs = [
     cmake
