From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ungoogled-chromium: 159.0.8154.58-1 -> 159.0.8154.107-1
Date: Thu, 17 Dec 2026 21:43:35 +0000
Message-ID: <603951.patch.39871cf07aec@nixpkgs.nixlore.dev>
In-Reply-To: <603951@nixpkgs.nixlore.dev>
References: <603951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603951/commits/39871cf07aec8578146109a8ed868810aa51997d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217214335.1-J5C0bg9VSBGsMki0OakY0eNNw7eG0FKqVtx7iSb4Y@z>

https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_0515809033.html

This update includes 236 security fixes.

(cherry picked from commit 6953527c0f17262926178d5b005b15fcdbeb238f)
---
 .../networking/browsers/chromium/info.json    | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 2d180ba400cc..8582c27de226 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -858,7 +858,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "159.0.8154.58",
+    "version": "159.0.8154.107",
     "deps": {
       "depot_tools": {
         "rev": "c4cdaeebba9b9ed92d041997317ffdbd042158ac",
@@ -870,16 +870,16 @@
         "hash": "sha256-nNCLvBf3YU1axEWxRYLR2pcpzB/O1VZKcC0yTK4eHRs="
       },
       "ungoogled-patches": {
-        "rev": "159.0.8154.58-1",
-        "hash": "sha256-eEBKxpTL5Ia4LNjoK3gfvwp0JMxiTgNW7X4VaF8mFc4="
+        "rev": "159.0.8154.107-1",
+        "hash": "sha256-LpJWaaoXnlFJjq2cURwMXJjQ65YpmuADtf82ji9tDUQ="
       },
       "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "dddaafb376caed960222ec039fe068737c3bb2db",
-        "hash": "sha256-PohUP4u31NG7F/5NzVVA793TEz0esDNr5dOuiJ6tHmA=",
+        "rev": "2a7b1f031fc4b877e64bbd3fd319b8ebe3d95db2",
+        "hash": "sha256-KdtfUBhZuhp5FFcpty6zELCspn2qShMU+u21hDGoOOc=",
         "postFetch": "find $out/third_party/blink/{manual_tests,perf_tests,tools,web_tests} $out/{chrome,chrome/updater,media,components,content}/test/data $out/third_party/sqlite/fuzz $out/tools/perf/testdata -type f ! -regex '.*\\.\\(gn\\|gni\\|grd\\|grdp\\|pydeps\\)$' -delete"
       },
       "src/third_party/clang-format/script": {
@@ -949,8 +949,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "2ec7b6db14f29fe82a4e69f8037811717b9cd92f",
-        "hash": "sha256-SXf5mv94n83Seu2avoK2NxwVtkbYOHa7Cb2Xq+rZ7GA="
+        "rev": "a7c669049dfa4981aa817c3132148d7e765645e2",
+        "hash": "sha256-Roal+KYVHA2uyFNszF3BOHEh2+l6vMqhY4WfRT6dcN0="
       },
       "src/third_party/angle/third_party/rapidjson/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Tencent/rapidjson",
@@ -984,8 +984,8 @@
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "8630c3c627c4b76719efac8be0824cb43b26d1c3",
-        "hash": "sha256-bwrXYFi1N2JxKCOadPVu/2okjeADwt1QzykmA6BZcEA="
+        "rev": "0628d9c29036aa59b0a6a27b9586ae8bf5340719",
+        "hash": "sha256-Ic0gNL0W+jXlgZgCgQkANkVVLRAkKBt6jIfwlClEAgM="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -1389,8 +1389,8 @@
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "6f89cfbcc99f02451106a82c97c05e5682364502",
-        "hash": "sha256-Q0/VQoAgL84SQTJ3WF5GtLYXn6Hdz8QQ0Iqx/UhiSS8="
+        "rev": "9b43d01d84dd08d99d9db9fcbdbe3d8095d30856",
+        "hash": "sha256-c6keN875khuirryUCRpdOuxWdalSyllaux7K5K7C+sU="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
@@ -1479,8 +1479,8 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "8ebce9f265a884d64320228ce83b383d7d5b6c06",
-        "hash": "sha256-2vHEKoacbB5u0g7jxg2YAS9KsfWmw7dNhyyDx0zixY0="
+        "rev": "0e1e2a6f7b72d979f6771d922c61c3c52323632a",
+        "hash": "sha256-Fe7e5fbYkm/wNwRSV1no8ep28ExmLJ5OG6qlPZbNWj8="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
@@ -1539,8 +1539,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "0426edc17189413179d678b2cb18ba27d97a364b",
-        "hash": "sha256-jC1ZNgop/EVrh3QJ8lKUNgWfTvj5Qcsjm3nhvTBlI3o="
+        "rev": "9512aca3e71f1f5b9d8148e3936b43e7213d3c91",
+        "hash": "sha256-s/zUgWF7PVFf5l7JV+XmXYVYWyt2VyQr0CA4vihTY0I="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -1704,8 +1704,8 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "f2f87d7723b08e31fde6cca9148937ce907309cf",
-        "hash": "sha256-LID0MMwNTEZ5x4sbROPYCZSfUKlz+aAqTnuMxDidfn8="
+        "rev": "ac27cdef9f6b34eb0df0842974001cc4fcca4dbc",
+        "hash": "sha256-cVJx//XUjZXN2i4HEr40M5GzaEqsYZftZeGq9qen5Uw="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
