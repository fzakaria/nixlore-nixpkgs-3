From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] electron-chromedriver_44: 44.11.5 -> 44.13.3
Date: Sat, 19 Dec 2026 17:26:59 +0000
Message-ID: <604736.patch.04d67d823d40@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/04d67d823d409592f64cf973fbf588cb7f502986
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219172659.gcrzNfxVKPHMhnGG7BomNayodp5z0oOHjAGqbSyBPDo@z>

- Changelog: https://github.com/electron/electron/releases/tag/v44.13.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.5...v44.13.3
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index b96346908f8e..00584794afda 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -21,12 +21,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "1010089a543f7a5d73f4fb2e7c2338cbb434972ad6c1ca55723d89f7491f9bb1",
-            "aarch64-linux": "28bcb3e83239ef924d574e432ad9209814ba129bca421c7d0ddc908626448ff4",
-            "headers": "0vglfs8rjswbyl31fskf8i0m30ivfnvaq20k2gwfn008a4jnd5xs",
-            "x86_64-linux": "bfb98b69abe09bc5cf6db6d35d4380415b4328f0fef294ff526408addaf7a471"
+            "aarch64-darwin": "ea371bb7f102bf25b9ed8445801fc154ec1d24f651470ff354dd89d6b5350b1e",
+            "aarch64-linux": "c23f2a8e9abfc479c2f00864b8916c15cabe785337f20a3e1c71cdbabc0bee38",
+            "headers": "1qc7zk070xjrifc5xb0yznm6ni7smciyswjv1abjnqdq0yh1ll7s",
+            "x86_64-linux": "a2de2b924453f2ab2d7c1a4073f01acf0d8a436f8c95d0b41226906d908b6efd"
         },
-        "version": "44.11.5"
+        "version": "44.13.3"
     },
     "45": {
         "hashes": {
