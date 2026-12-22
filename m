From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bilibili-tui: 1.1.1 -> 1.1.2
Date: Tue, 22 Dec 2026 19:28:49 +0000
Message-ID: <606084.patch.5e9273a09929@nixpkgs.nixlore.dev>
In-Reply-To: <606084@nixpkgs.nixlore.dev>
References: <606084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606084/commits/5e9273a099290c15cdb3764800f3b2a11e407327
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
index 38ca15a543b8..e9c834333a4a 100644
--- a/pkgs/by-name/bi/bilibili-tui/package.nix
+++ b/pkgs/by-name/bi/bilibili-tui/package.nix
@@ -16,17 +16,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bilibili-tui";
-  version = "1.1.1";
+  version = "1.1.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MareDevi";
     repo = "bilibili-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FS2m/zqECDEiYnKMIqeugFrZKyLSPg83eUiHCr/114M=";
+    hash = "sha256-P0WOvEEP9R36K8LSNxcB4Vy6UVxu/NdpVk8sBc021HM=";
   };
 
-  cargoHash = "sha256-Z0m7qEM2AvJRL9TXmC7vDzYE9O0hLFbwwwry/MFBYUA=";
+  cargoHash = "sha256-5Unr9plQt2PxyWOgoYnLJ7WgpQNU/7gKlk0YtzSKdyA=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
