From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inhibridge: 0.3.0 -> 0.4.1
Date: Tue, 22 Dec 2026 17:19:44 +0000
Message-ID: <606038.patch.a61558cdfa81@nixpkgs.nixlore.dev>
In-Reply-To: <606038@nixpkgs.nixlore.dev>
References: <606038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606038/commits/a61558cdfa81145fccfa8bbb5a92a65bbea17332
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/Scrumplex/inhibridge/compare/0.3.0...0.4.1

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/in/inhibridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inhibridge/package.nix b/pkgs/by-name/in/inhibridge/package.nix
index 409fcd30e880..095cccc1a92c 100644
--- a/pkgs/by-name/in/inhibridge/package.nix
+++ b/pkgs/by-name/in/inhibridge/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inhibridge";
-  version = "0.3.0";
+  version = "0.4.1";
 
   src = fetchFromCodeberg {
     owner = "Scrumplex";
     repo = "inhibridge";
     rev = finalAttrs.version;
-    hash = "sha256-cKVw3Gd4Ml8BeXjZqTN6ToeRzO9PI+Sn45gpltlRuWM=";
+    hash = "sha256-uHtgHittHg7MdVif+LJgCZkFjMQ4Hc6Fs167YZAKnas=";
   };
 
-  cargoHash = "sha256-bW0+oZJO4JFgDuLl5f7iVorSyN/ro+BRSTX0j15Oqb4=";
+  cargoHash = "sha256-xJLESZVnAmarMAsNM4gHgidD9knJIml4hPo+9Qr6tPA=";
 
   meta = {
     homepage = "https://codeberg.org/Scrumplex/inhibridge";
