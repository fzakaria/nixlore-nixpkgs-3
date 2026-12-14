From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libetebase: 0.5.8 -> 0.6.0
Date: Mon, 14 Dec 2026 23:01:47 +0000
Message-ID: <602542.patch.ef13a7858b03@nixpkgs.nixlore.dev>
In-Reply-To: <602542@nixpkgs.nixlore.dev>
References: <602542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602542/commits/ef13a7858b033b49aff8de1a1426d80f4cfb79a2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/etesync/libetebase/blob/v0.6.0/ChangeLog.md
diff: https://github.com/etesync/libetebase/compare/v0.5.8...v0.6.0
---
 pkgs/by-name/li/libetebase/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
index 36c513c74668..98cef60bd101 100644
--- a/pkgs/by-name/li/libetebase/package.nix
+++ b/pkgs/by-name/li/libetebase/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libetebase";
-  version = "0.5.8";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "etesync";
     repo = "libetebase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B+MfnYbxIbgMHFWWOYhap1MEbV3/NNYuR9goJDTNn9A=";
+    hash = "sha256-FZAl6+lbKRHotyNuswR1V52HnW9mICn4IGDShAaIbQc=";
   };
 
-  cargoHash = "sha256-ZLQFERi38+0SUxWaYAL4AepgVuAQKo9pxjcMkzA55BM=";
+  cargoHash = "sha256-hSD9e979p4CPDLSsYe2rL8zm7fD+JEBn+WmNa86pDLA=";
 
   nativeBuildInputs = [ pkg-config ];
 
