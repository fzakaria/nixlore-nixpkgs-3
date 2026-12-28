From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uzdoom: 5.0.4 -> 5.0.5
Date: Mon, 28 Dec 2026 15:30:12 +0000
Message-ID: <608537.patch.71f4720a4a13@nixpkgs.nixlore.dev>
In-Reply-To: <608537@nixpkgs.nixlore.dev>
References: <608537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608537/commits/71f4720a4a13773772a87d422ff10bf61e6185b2
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/UZDoom/UZDoom/compare/5.0.4...5.0.5

Changelog: https://github.com/UZDoom/UZDoom/releases/tag/5.0.5
---
 pkgs/by-name/uz/uzdoom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index 7fc19dfd175b..968d749b22ea 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uzdoom";
-  version = "5.0.4";
+  version = "5.0.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "UZDoom";
     repo = "UZDoom";
     tag = finalAttrs.version;
-    hash = "sha256-+6+i6mUQr+zrA+dy/g86NqAVJtye4kKs0ALI+55ceHg=";
+    hash = "sha256-A3aYTeHHzZPVdMWDaR2OtNkJ6PdYtZjkHh/t1ighi5k=";
   };
 
   outputs = [ "out" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "doc" ];
