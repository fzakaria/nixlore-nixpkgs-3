From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnx: 1.23.2 -> 1.24.0
Date: Mon, 21 Dec 2026 09:15:24 +0000
Message-ID: <605394.patch.f6b521817ba9@nixpkgs.nixlore.dev>
In-Reply-To: <605394@nixpkgs.nixlore.dev>
References: <605394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605394/commits/f6b521817ba9b964d71bb41fd927e1373c05c0ba
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onnx/onnx/compare/v1.23.2...v1.24.0

Changelog: https://github.com/onnx/onnx/releases/tag/v1.24.0
---
 pkgs/by-name/on/onnx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
index 1c4cf732b9b5..2436833d52e6 100644
--- a/pkgs/by-name/on/onnx/package.nix
+++ b/pkgs/by-name/on/onnx/package.nix
@@ -32,13 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "onnx";
-  version = "1.23.2";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "onnx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5o8WhE8nQbDWN2gDs+HF1wrXbMqYg5/h0FrF5y1cils=";
+    hash = "sha256-37Obka3+81H5XpEaYEE2VW3FbUt0bCoVmC34NmQ04dw=";
   };
 
   postPatch = ''
