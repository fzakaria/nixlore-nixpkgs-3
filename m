From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/92] chromium,chromedriver: 159.0.8154.107 -> 159.0.8154.112
Date: Fri, 18 Dec 2026 20:43:00 +0000
Message-ID: <604396.patch.1fcf94538262@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/1fcf94538262dc037e2a51a72bc4b827c1299914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_01147941507.html

This update includes 16 security fixes.

CVEs:
CVE-2026-155242 CVE-2026-155243 CVE-2026-155244 CVE-2026-155245
CVE-2026-155246 CVE-2026-155247 CVE-2026-155248 CVE-2026-155249
CVE-2026-155250 CVE-2026-155251 CVE-2026-155252 CVE-2026-155253
CVE-2026-155254 CVE-2026-155255 CVE-2026-155256 CVE-2026-155257

(cherry picked from commit 2a159d5bb8f00b34023184f1698f7ef7802bb8b7)
---
 .../networking/browsers/chromium/info.json    | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 8582c27de226..8b2319cf8fdf 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "159.0.8154.107",
+    "version": "159.0.8154.112",
     "chromedriver": {
-      "version": "159.0.8154.108",
-      "hash_darwin": "sha256-FIVWk1lCakKfqZbn9QfQFnF6XEMmPRFW8nBeMwi0k5g=",
-      "hash_darwin_aarch64": "sha256-JKuhHbflKPTJKVyQvE/MBdZIyP7dKQK2rhXdaAeg/yY="
+      "version": "159.0.8154.113",
+      "hash_darwin": "sha256-K5JzD44NgP2flues1D8fgnmt5Py7PI5dzqpVWuasnmo=",
+      "hash_darwin_aarch64": "sha256-MkkiSiNz5DVdeVc2BqmQlpEf4ZRwTT3th/mMBVEdD9M="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "2a7b1f031fc4b877e64bbd3fd319b8ebe3d95db2",
-        "hash": "sha256-KdtfUBhZuhp5FFcpty6zELCspn2qShMU+u21hDGoOOc=",
+        "rev": "320e043c27115e490236803d38a3bac84239eff5",
+        "hash": "sha256-R6IxonDa0wPBzIskGCgeLWt5/WjFvGjjOXDc9SDM2R4=",
         "postFetch": "find $out/third_party/blink/{manual_tests,perf_tests,tools,web_tests} $out/{chrome,chrome/updater,media,components,content}/test/data $out/third_party/sqlite/fuzz $out/tools/perf/testdata -type f ! -regex '.*\\.\\(gn\\|gni\\|grd\\|grdp\\|pydeps\\)$' -delete"
       },
       "src/third_party/clang-format/script": {
@@ -127,8 +127,8 @@
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "0628d9c29036aa59b0a6a27b9586ae8bf5340719",
-        "hash": "sha256-Ic0gNL0W+jXlgZgCgQkANkVVLRAkKBt6jIfwlClEAgM="
+        "rev": "0538bada48babf48af3401c0a34706536fd46a3d",
+        "hash": "sha256-ph/Yw30UT0PDC2Aniu0NK6iZauqHPI9H99c7zElw/8Y="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -297,8 +297,8 @@
       },
       "src/third_party/ffmpeg": {
         "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git",
-        "rev": "50888952b9399d6f95316f19916d1a8ba31765d5",
-        "hash": "sha256-+oEBChSdxKBi4F6sjZOwK/dGktwxMzOv5SgF+FQzCIA="
+        "rev": "69fcec9338cdd9f1c48ee80851c2edbb337328b7",
+        "hash": "sha256-EjlCzt5zHOXHBgw1I+gbEu7qNBuBCbIjvEpDSuRNkCA="
       },
       "src/third_party/flac": {
         "url": "https://chromium.googlesource.com/chromium/deps/flac.git",
