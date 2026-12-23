From: "Grische" <github@grische.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: 2.1.355 -> 2.1.357
Date: Wed, 23 Dec 2026 06:24:12 +0000
Message-ID: <606291.patch.8d4541862b0c@nixpkgs.nixlore.dev>
In-Reply-To: <606291@nixpkgs.nixlore.dev>
References: <606291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606291/commits/8d4541862b0cfa2416a76ca52b1955e0507caf0c
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude:claude-opus-5-6
---
 .../anthropic.claude-code/default.nix         |  8 +--
 pkgs/by-name/cl/claude-code/manifest.zst.json | 52 +++++++++----------
 2 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 4d432b273356..c7109b905b13 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -21,22 +21,22 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-kFbSrea7+WY0IXxxKRQzvNmQHha762bL2g/drnXPPow=";
+          hash = "sha256-Gy5lrdL0XrWrD8cOnslfY6Y/PhOWdIgXvsqmX/Q4jms=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-Hyopk4uwhxpyYUsS86Pj1D3XUX8OLCUVA8Dv4DrZ1vU=";
+          hash = "sha256-WJdDaidOR9n3NW6Nkq6Fqg8puSG7i9niKMlZMmJuV1U=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-KvvRiXB7X7/KakYxRQ7wuroK8jsrHlFKi0GSMN6DqoE=";
+          hash = "sha256-E4QlvAe4Xlt4iliacZgFjVzIjoep0kLGinUOPeWjZaE=";
         };
       };
     in
     {
       name = "claude-code";
       publisher = "anthropic";
-      version = "2.1.355";
+      version = "2.1.357";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 105a50d43185..208dd45eb5d0 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,63 +1,61 @@
 {
-  "version": "2.1.355",
+  "version": "2.1.357",
   "manifestSignatureEnforcement": "flag",
   "rollbackIndex": 1,
-  "commit": "19164ba72eec79de40fc30ae8e6ecc23bb2584a9",
-  "buildDate": "2026-12-22T02:56:24Z",
+  "commit": "86501ec885b46caf5007600d20226369d945b013",
+  "buildDate": "2026-12-23T01:55:44Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "ab57703c66f6da53767aba34309ba69dea142dcc1a39bd4845878ec6db94b026",
-      "size": 120472894,
+      "checksum": "72ff1e8731e95610283ceefb19941c99c0320e1ec3a116b0d273bdf4d33ed70e",
+      "size": 120502360,
       "bundle": {
-        "checksum": "ade3ec381d7fc6af66345d12a76290387ad6dce70c29850d60c6a83cf4a141a6",
-        "size": 120486604
+        "checksum": "72a7498efce8a35ed4c73159f9e06970a9ea59c000cd4bb9b7860fd07b4fe70c",
+        "size": 120506159
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "8e0dad10ec0077a812886ea72a9f563617185e55238de5e0fbf27f16391662fe",
-      "size": 125047285,
+      "checksum": "01bb2c615177de4e1625585603fde718137b5c0aac47a70f030f68a525772b8a",
+      "size": 125074736,
       "bundle": {
-        "checksum": "50232f6a54c999da4eb15d2753a6d2cfeb1422f18d9d3d254a0f1bc2cd4424d6",
-        "size": 125039439
+        "checksum": "02877288615504f510e364d7d73ae3f178cf1070e17efa9881103bde7f48a4ae",
+        "size": 125078265
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "95a32606169178802aeb6196df14ba3b79dab9ce77c7d10e7ca36f8dbe2ee869",
-      "size": 129610919
+      "checksum": "5f77998705cb1de090977fa74dfbe68451ff1edd99189f88cf3c6906de1cc6f0",
+      "size": 129614720
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "e0e4c62c5d9c9ae6b8c66104ab3dedca89d8b702fddd21a219a44e4a57a18426",
-      "size": 130720506
+      "checksum": "c81b613497998c45b2e87dfb0416a35aefbe0656a7401a05b98d4b108032d2df",
+      "size": 130734397
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "801ebc49b0d3a9276cd99f8fb514ac57af88b9acc8afdfe6007ec5084ee4b9fb",
-      "size": 125623885
+      "checksum": "95fa691b09e2340047d77fc0f9f488f3a5c9937e5d7e91c1e0512d4ed9d21398",
+      "size": 125674321
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "34fca3199647e76a253f8bd43f202f44800f16feb5fba9cc29bf476a31ccad38",
-      "size": 126618465
+      "checksum": "f45efeea541d5e8509e1fec373646b054f6d471ff19579d7af800ecbe8587015",
+      "size": 126664265
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "3a052a0fad0ab96eb6e6447c5e5aaf40cd1b8b49e8af8a3ff3959257e4c60430",
-      "size": 133249737
+      "checksum": "9343713822f8469f9af944080e31451d573cc29d0b1e1a9a647539d7017207a8",
+      "size": 133274340
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "081c14f6eb49fed54533bc2b1543a2094d8e9f721d8c05c825772101ae0b193a",
-      "size": 129354086
+      "checksum": "e3995b2a63d01135ada9f94f886e54cfb0b9ea01cb906e0f22f22dcb3ca88cc2",
+      "size": 129383412
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.321",
-      "0.3.322",
       "0.3.323",
       "0.3.324",
       "0.3.325",
@@ -85,7 +83,9 @@
       "0.3.351",
       "0.3.352",
       "0.3.353",
-      "0.3.354"
+      "0.3.354",
+      "0.3.355",
+      "0.3.356"
     ],
     "harnessSchema": 1
   }
