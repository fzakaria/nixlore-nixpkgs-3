From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/92] ungoogled-chromium: 159.0.8154.107-1 -> 159.0.8154.112-1
Date: Fri, 18 Dec 2026 20:43:01 +0000
Message-ID: <604396.patch.38f29e0fe271@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/38f29e0fe271da13be569f649abd5fdb58556a1c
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

(cherry picked from commit c9b390f6661d679585180d2722ad03adf9a46702)
---
 .../networking/browsers/chromium/info.json     | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 8b2319cf8fdf..979796c24217 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -858,7 +858,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "159.0.8154.107",
+    "version": "159.0.8154.112",
     "deps": {
       "depot_tools": {
         "rev": "c4cdaeebba9b9ed92d041997317ffdbd042158ac",
@@ -870,16 +870,16 @@
         "hash": "sha256-nNCLvBf3YU1axEWxRYLR2pcpzB/O1VZKcC0yTK4eHRs="
       },
       "ungoogled-patches": {
-        "rev": "159.0.8154.107-1",
-        "hash": "sha256-LpJWaaoXnlFJjq2cURwMXJjQ65YpmuADtf82ji9tDUQ="
+        "rev": "159.0.8154.112-1",
+        "hash": "sha256-rMMZcgCOmQeDRzWlAGWd9u+i1EMLIls4Kh8CkgHQ0/8="
       },
       "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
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
@@ -984,8 +984,8 @@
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
@@ -1154,8 +1154,8 @@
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
