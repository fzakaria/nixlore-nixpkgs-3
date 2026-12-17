From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass-cli: 2.8.1 -> 2.8.2
Date: Thu, 17 Dec 2026 12:35:55 +0000
Message-ID: <603706.patch.cbb2c64b47e6@nixpkgs.nixlore.dev>
In-Reply-To: <603706@nixpkgs.nixlore.dev>
References: <603706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603706/commits/cbb2c64b47e6ffdc6778af04866efd08b2cc92de
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/protonpass/pass-cli/blob/main/CHANGELOG.md#282-2026-12-17
Diff: https://github.com/protonpass/pass-cli/compare/2.8.1...2.8.2
---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 7fd27087fed2..bb2a8020714b 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proton-pass-cli";
-  version = "2.8.1";
+  version = "2.8.2";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "protonpass";
     repo = "pass-cli";
     tag = finalAttrs.version;
-    hash = "sha256-YlBTTRkeJOr6NcL5A7KaXQddSjzfsSQCtsgZEk004Zo=";
+    hash = "sha256-tbn4Fd8ID2lDSxB14n3p9c4L6fQGJUs6CdbfeXRmB9k=";
   };
 
-  cargoHash = "sha256-ojEu303Fw6Kp3LfL6eGBVsK1HHJpKUCWf8Kw/WTQzDA=";
+  cargoHash = "sha256-LeBZUf8RSiBDL5HuTqT3S2zKHgq4yiOcFTlXp8ggsfc=";
 
   # pass-uniffi-bindgen generates the Python bindings via maturin; its source
   # directory is not published in the GitHub repo, so it can't be a member
