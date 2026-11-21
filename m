From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] systemctl-tui: 0.8.0 -> 0.9.2
Date: Sat, 21 Nov 2026 12:31:30 +0000
Message-ID: <591265.patch.3f098f51581a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3f098f51581aaf6002f8fd72d3b7e73ae9de4460
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rgwood/systemctl-tui/compare/v0.8.0...v0.9.2

Changelog: https://github.com/rgwood/systemctl-tui/releases/tag/v0.9.2
---
 pkgs/by-name/sy/systemctl-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemctl-tui/package.nix b/pkgs/by-name/sy/systemctl-tui/package.nix
index 6d9ad2013e7e..c57ef9c9dfe2 100644
--- a/pkgs/by-name/sy/systemctl-tui/package.nix
+++ b/pkgs/by-name/sy/systemctl-tui/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "systemctl-tui";
-  version = "0.8.0";
+  version = "0.9.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rgwood";
     repo = "systemctl-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vsllvCDHQy9EH0X1RRp5N3DISTrWFi6rywUp3wL42ks=";
+    hash = "sha256-Xo7AMuKEq9ytwX8+taJ7ciwNK2MYI2ypNQCpnGpOJ9w=";
   };
 
-  cargoHash = "sha256-kb56IKlwPW5VMdFMz+6tgfqBTeqJbDECO2LXNAQleuI=";
+  cargoHash = "sha256-1TYTXa04ePiuv5yTJXTy1SlVDWuuoh46tCRncBzfIz4=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
