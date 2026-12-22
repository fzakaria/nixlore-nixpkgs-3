From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry-egui: 0.2.1 -> 0.3.0
Date: Tue, 22 Dec 2026 09:14:13 +0000
Message-ID: <605928.patch.207773e90414@nixpkgs.nixlore.dev>
In-Reply-To: <605928@nixpkgs.nixlore.dev>
References: <605928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605928/commits/207773e90414c02b34a7ace85290d07696ca5f3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222091413.xwtuEp09_q0UCq8VMGRvmgS2qWNRhjU5VrWXd7F8WwY@z>

---
 pkgs/by-name/pi/pinentry-egui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pinentry-egui/package.nix b/pkgs/by-name/pi/pinentry-egui/package.nix
index 16233258d191..3b6be773fde8 100644
--- a/pkgs/by-name/pi/pinentry-egui/package.nix
+++ b/pkgs/by-name/pi/pinentry-egui/package.nix
@@ -18,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pinentry-egui";
-  version = "0.2.1";
+  version = "0.3.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dsociative";
     repo = "pinentry-egui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rQqJRhsZXQc7DlpzjAF+r/979bjx1vksPzpjHOYfbjU=";
+    hash = "sha256-ksV1JOE7KuKH3G4NrDxDGxUwtXQ0cfMlu3on1vxagiU=";
   };
 
-  cargoHash = "sha256-UufCu0MIYEN0ezn7y4OSuutiYwkbiCfx0xAHWnMEm3A=";
+  cargoHash = "sha256-ssTeHIOJ3czHxU6WSyLL66zrKIzMSl+FJXKz0dHZOAQ=";
 
   nativeBuildInputs = [ pkg-config ];
 
