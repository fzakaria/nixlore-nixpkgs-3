From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] fosrl-pangolin: 1.28.2 -> 1.28.3
Date: Mon, 21 Dec 2026 23:12:14 +0000
Message-ID: <605757.patch.9d9a89f0ffa0@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/9d9a89f0ffa0335fd9f0b8b44459336a540ce8c7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fosrl/pangolin/compare/1.28.2...1.28.3

Changelog: https://github.com/fosrl/pangolin/releases/tag/1.28.3
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index 6fba34ab56af..f561d15a0d24 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -37,7 +37,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.28.2";
+  version = "1.28.3";
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
@@ -45,7 +45,7 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-7kTZuG0gH0LEh+cWk59WjpmDQvn8BG+HXaI/mIG9Q38=";
+    hash = "sha256-27THDPIXM0wryoZPDtxYxjakDE5JpSWeXHWYqYPHH4c=";
   };
 
   nodejs = nodejs_24;
