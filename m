From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] electron-chromedriver_44: 44.11.5 -> 44.13.3
Date: Tue, 22 Dec 2026 13:38:19 +0000
Message-ID: <605982.patch.03cea0bc9b77@nixpkgs.nixlore.dev>
In-Reply-To: <605982@nixpkgs.nixlore.dev>
References: <605982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605982/commits/03cea0bc9b77f0e1f78010f725ea1d013256e3dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.13.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.5...v44.13.3

(cherry picked from commit 04d67d823d409592f64cf973fbf588cb7f502986)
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
