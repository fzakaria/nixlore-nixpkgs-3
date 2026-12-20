From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron-mail: 5.3.10 -> 5.3.11
Date: Sun, 20 Dec 2026 07:23:03 +0000
Message-ID: <604959.patch.44907a7b0b6e@nixpkgs.nixlore.dev>
In-Reply-To: <604959@nixpkgs.nixlore.dev>
References: <604959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604959/commits/44907a7b0b6e5f13c9a0a54f058fb2bad45bfd52
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electron-mail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/electron-mail/package.nix b/pkgs/by-name/el/electron-mail/package.nix
index 24a84710e91b..e761d1751af8 100644
--- a/pkgs/by-name/el/electron-mail/package.nix
+++ b/pkgs/by-name/el/electron-mail/package.nix
@@ -9,16 +9,16 @@
 
 let
   pname = "electron-mail";
-  version = "5.3.10";
+  version = "5.3.11";
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-linux-x86_64.AppImage";
-      hash = "sha256-dzWp1HsFHGurzxqzLcNsUvcSEFcuushcwtUL+ogOoAg=";
+      hash = "sha256-A4yao3dL7eFwHF+h3M0hFXkAjvNCG/Aw11OofmgvV8U=";
     };
     aarch64-darwin = fetchurl {
       url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-mac-arm64.dmg";
-      hash = "sha256-eGOpOBZ/6CSBaFFXxD0tYdhWPCTwR9n+/stsEH7vR2U=";
+      hash = "sha256-Y/lmXoI2rIuds4/JBUiSd/XuwCWDqxeOyFgjKNNTDZs=";
     };
   };
 
