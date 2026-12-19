From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] electron-source.electron_45: 45.4.1 -> 45.8.2
Date: Sat, 19 Dec 2026 17:26:55 +0000
Message-ID: <604736.patch.cf3674ef4829@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/cf3674ef4829b96aa4980d99b1c9204816f62496
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219172655.qQlUZ0Eqr6f22gBDozsFr07PxU_qu6PQWZGGe_op9wE@z>

- Changelog: https://github.com/electron/electron/releases/tag/v45.8.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.4.1...v45.8.2
---
 pkgs/development/tools/electron/info.json | 54 +++++++++++------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 2f5ce039ea3d..95f632091300 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2927,7 +2927,7 @@
         "version": "44.13.3"
     },
     "45": {
-        "chrome": "156.0.8078.100",
+        "chrome": "156.0.8078.159",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2936,15 +2936,15 @@
                     "version": "0-unstable-2026-09-28"
                 }
             },
-            "version": "156.0.8078.100"
+            "version": "156.0.8078.159"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-/s4EFLxijK+96BAjQeSThGFvR+Mr9PFCDMs4Qp0sV+E=",
-                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "156.0.8078.100",
+                    "hash": "sha256-cGzPimnJWP5AB0Vp6RABIdGsycXKWJBoFHuk/32HOXQ=",
+                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $(find $out/media/test/data -mindepth 1 -maxdepth 1 ! -name README.md ! -name trun_overflow.mp4); ",
+                    "tag": "156.0.8078.159",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2991,10 +2991,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-YJ8ZzGHAxbxsObw/+J2D48/qQwiQRRCrot6z+Gx3F9s=",
+                    "hash": "sha256-czoktXqyfSFzxnTUc2MzjHWd8ABUzkDZpmJm3GhzBLk=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v45.4.1"
+                    "tag": "v45.8.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3024,8 +3024,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-kZr/gk9004kxFpHUgQkEs1gdcOhUI7Bt8DPPg8OL3r8=",
-                    "rev": "f10470c77e4810ece55cbe8e08469a31610e92f4",
+                    "hash": "sha256-I702fjeCujxpc7yqPHnKq/fY8yxwonObYaVmg1eQLTY=",
+                    "rev": "2a315502958c6e7ec3027e57f3d9b395ffa37f2a",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3216,8 +3216,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-JlQdL/AiyHYLd1Zvjn4z+sjeawTw5v++bBdkIzxIzbE=",
-                    "rev": "8bc8ddaf2862f417b8b4e3ffc016adcc8f37ac04",
+                    "hash": "sha256-S4JHkkXuUHctQxo5+I9HFd8Tt2N/sGWMqPss+pD3mfE=",
+                    "rev": "6987b361e971a3bb1af25b2c6580192ad5944204",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3248,8 +3248,8 @@
             },
             "src/third_party/dawn/third_party/directx-shader-compiler/src": {
                 "args": {
-                    "hash": "sha256-KZE9Kl5hDRPOwj6wW14EDx4wPcJy12w3l+s/7I2PhfY=",
-                    "rev": "9757d44faa47de7e8d1bb731c30551ec608624f9",
+                    "hash": "sha256-+ACzdoeHEC2Th1niEpDvq4U/B3t5GlV6ZDgTdlc+Np8=",
+                    "rev": "f869e9f3ec345874890bd724d6ecb518a8a522cb",
                     "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3344,10 +3344,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-+UMKDBSfUVFo1pn/Twf6Q7POeC+nEGmuTmeIS2DWj7E=",
+                    "hash": "sha256-4lFl/xQThH/O0PclUaBKoUAkAh5d+n6PAzpk0A1LImc=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.22.3"
+                    "tag": "v24.24.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3521,8 +3521,8 @@
             },
             "src/third_party/icu": {
                 "args": {
-                    "hash": "sha256-NyI7WHTxiynOyYkkQAnaXsBsJDNlCtKiJNLpSGKwPxU=",
-                    "rev": "c670d124c9b6aa92c0b492cf543808300e0e6103",
+                    "hash": "sha256-+gYKnnz3YTyWnX9xekotR5KIc05vEm8xFIpvPDKvTHw=",
+                    "rev": "c66ba5d8cda8b645d16778c92c902a871c0fd45c",
                     "url": "https://chromium.googlesource.com/chromium/deps/icu.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3721,8 +3721,8 @@
             },
             "src/third_party/libvpx/source/libvpx": {
                 "args": {
-                    "hash": "sha256-L9Wjsr67RgZ1bj686Y7N5nweg2fmUzuR6IkezoMGHiU=",
-                    "rev": "de61454cf81594d5927899da122fc53dcc4a846e",
+                    "hash": "sha256-NZK/hjynGk+PtlHABVP89Ty5h+Y1b33damqisa7oNV4=",
+                    "rev": "2eb729d98183338521ff0d5d63227f4f6bd6d97b",
                     "url": "https://chromium.googlesource.com/webm/libvpx.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3890,8 +3890,8 @@
             },
             "src/third_party/pdfium": {
                 "args": {
-                    "hash": "sha256-DdoMSaiwAb+nyq1Wppyv24S1ooR2XBDl6ydfD4O0t/U=",
-                    "rev": "c97f02a3519c99d5969514970fd8186318cdb2b0",
+                    "hash": "sha256-M/srHhaQaivpYdVLcYo8sGxb4QrjBdLCIM3s/GIMgoY=",
+                    "rev": "8b21800ddb53d8fb88c604bf3c3299be408b8c3f",
                     "url": "https://pdfium.googlesource.com/pdfium.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4002,8 +4002,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-A3kKI8dZDDbkvo0QRcuh3Gd1A0vaoj1hBwkKCX4EYts=",
-                    "rev": "b9d4bd31151a23702bc2cb76e7ea053c0f48daa5",
+                    "hash": "sha256-9PcNWOy8pTv25RVv/NgWEra40X6xcrMm9fvAkjpCBLU=",
+                    "rev": "964be38291b5e4b795b8e1f8c6dbefc3b6705117",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4334,8 +4334,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-BLU5tgfZxx2v4GqHHo86ab+fTWmJuTIBzRmBInXEaT8=",
-                    "rev": "5e51e9c6079c7fa65ca75e7919c81ea50734302e",
+                    "hash": "sha256-7EcW1pcNuri67rS3PV+NTnF4H7W3DUiOwjO3TFbXzS8=",
+                    "rev": "4d0da82b9233131707db95a3a965a30e653f2688",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4457,7 +4457,7 @@
             }
         },
         "modules": "150",
-        "node": "24.22.3",
-        "version": "45.4.1"
+        "node": "24.24.0",
+        "version": "45.8.2"
     }
 }
