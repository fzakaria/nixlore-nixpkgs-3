From: "mayonster" <mayonster@mayonster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-stable: 2.1.25 -> 2.1.28
Date: Mon, 21 Dec 2026 22:14:57 +0000
Message-ID: <605742.patch.ee13fff79d0e@nixpkgs.nixlore.dev>
In-Reply-To: <605742@nixpkgs.nixlore.dev>
References: <605742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605742/commits/ee13fff79d0ec7ac5587d11796b59a382160c0c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b605c0bbe288fff8001c811de6f9dc04a28e3b92)
---
 pkgs/by-name/fa/factorio/versions.json | 152 ++++++++++++-------------
 1 file changed, 76 insertions(+), 76 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 32184c4153ca..47e5b8c389e4 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,27 +3,27 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.27.tar.xz",
-          "factorio_linux-arm64_2.1.27.tar.xz"
+          "factorio_linux-arm64_2.1.28.tar.xz",
+          "factorio_linux-arm64_2.1.28.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.27.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.28.tar.xz",
         "needsAuth": true,
-        "sha256": "17824fc60af0a9cee6a54101832f5687d478685d805e5b6f260e007c551f4cf8",
+        "sha256": "ca1d528028d85b03071cee0cfc85f70d4b0ae37735283194adf88fa49d8a67de",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.27/alpha/linux-arm64",
-        "version": "2.1.27"
+        "url": "https://factorio.com/get-download/2.1.28/alpha/linux-arm64",
+        "version": "2.1.28"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.25.tar.xz",
-          "factorio_linux-arm64_2.1.25.tar.xz"
+          "factorio_linux-arm64_2.1.28.tar.xz",
+          "factorio_linux-arm64_2.1.28.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.25.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.28.tar.xz",
         "needsAuth": true,
-        "sha256": "e85a2962e444e5b75bc21352c6a0ebce9a3a6fa520ecf0690af60ba96f03aec7",
+        "sha256": "ca1d528028d85b03071cee0cfc85f70d4b0ae37735283194adf88fa49d8a67de",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.25/alpha/linux-arm64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.28/alpha/linux-arm64",
+        "version": "2.1.28"
       }
     },
     "demo": {
@@ -55,55 +55,55 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.27.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.27.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.28.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.28.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.27.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.28.tar.xz",
         "needsAuth": true,
-        "sha256": "49b5cbea840af0a37ab0ceff11af3edb7d380c6b0d69ec31457810cad42862d4",
+        "sha256": "50df57067d8809fc527cecd97878a42eccafc54bf4de6bf6bcf4e3e69352a897",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.27/expansion/linux-arm64",
-        "version": "2.1.27"
+        "url": "https://factorio.com/get-download/2.1.28/expansion/linux-arm64",
+        "version": "2.1.28"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.25.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.25.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.28.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.28.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.25.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.28.tar.xz",
         "needsAuth": true,
-        "sha256": "ee2de5baa823276a645f37b701741a49baca1a391679b31429e46e5f6b2d0dc9",
+        "sha256": "50df57067d8809fc527cecd97878a42eccafc54bf4de6bf6bcf4e3e69352a897",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.25/expansion/linux-arm64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.28/expansion/linux-arm64",
+        "version": "2.1.28"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.27.tar.xz",
-          "factorio-headless_linux-arm64_2.1.27.tar.xz",
-          "factorio_headless_arm64_2.1.27.tar.xz"
+          "factorio-headless_linux-arm64_2.1.28.tar.xz",
+          "factorio-headless_linux-arm64_2.1.28.tar.xz",
+          "factorio_headless_arm64_2.1.28.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.27.tar.xz",
+        "name": "factorio_headless_arm64-2.1.28.tar.xz",
         "needsAuth": false,
-        "sha256": "a37203fa3457e262955803d97fa97c6e7a8defe3f1fff8f1f7908209c4461104",
+        "sha256": "6bae145cd0b43396a913be4c62f8e0d6b5a9a15fc4b90f169c76f962e5840fab",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.27/headless/linux-arm64",
-        "version": "2.1.27"
+        "url": "https://factorio.com/get-download/2.1.28/headless/linux-arm64",
+        "version": "2.1.28"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.25.tar.xz",
-          "factorio-headless_linux-arm64_2.1.25.tar.xz",
-          "factorio_headless_arm64_2.1.25.tar.xz"
+          "factorio-headless_linux-arm64_2.1.28.tar.xz",
+          "factorio-headless_linux-arm64_2.1.28.tar.xz",
+          "factorio_headless_arm64_2.1.28.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.25.tar.xz",
+        "name": "factorio_headless_arm64-2.1.28.tar.xz",
         "needsAuth": false,
-        "sha256": "c10ab4008043713b6e37097850c69ff675acac7ab965e87d768ce46d0c1753fd",
+        "sha256": "6bae145cd0b43396a913be4c62f8e0d6b5a9a15fc4b90f169c76f962e5840fab",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.25/headless/linux-arm64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.28/headless/linux-arm64",
+        "version": "2.1.28"
       }
     }
   },
@@ -111,27 +111,27 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.27.tar.xz",
-          "factorio_linux_2.1.27.tar.xz"
+          "factorio_linux64_2.1.28.tar.xz",
+          "factorio_linux_2.1.28.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.27.tar.xz",
+        "name": "factorio_alpha_x64-2.1.28.tar.xz",
         "needsAuth": true,
-        "sha256": "72bbc11f08e84424e37444b8f6038693a69f24d28488c93a1ffd8d5f4e17ae44",
+        "sha256": "af1a1de1d30d57e00a11f3335b0c5f3b7a0c6f8c7b2230e81b954e3edb603915",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.27/alpha/linux64",
-        "version": "2.1.27"
+        "url": "https://factorio.com/get-download/2.1.28/alpha/linux64",
+        "version": "2.1.28"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.25.tar.xz",
-          "factorio_linux_2.1.25.tar.xz"
+          "factorio_linux64_2.1.28.tar.xz",
+          "factorio_linux_2.1.28.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.25.tar.xz",
+        "name": "factorio_alpha_x64-2.1.28.tar.xz",
         "needsAuth": true,
-        "sha256": "09d57c7b59c4d02b537e5ab5d50e68baa6c7bfb74f31bde99179da7b40b1ba27",
+        "sha256": "af1a1de1d30d57e00a11f3335b0c5f3b7a0c6f8c7b2230e81b954e3edb603915",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.25/alpha/linux64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.28/alpha/linux64",
+        "version": "2.1.28"
       }
     },
     "demo": {
@@ -163,55 +163,55 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.27.tar.xz",
-          "factorio-space-age_linux_2.1.27.tar.xz"
+          "factorio-space-age_linux64_2.1.28.tar.xz",
+          "factorio-space-age_linux_2.1.28.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.27.tar.xz",
+        "name": "factorio_expansion_x64-2.1.28.tar.xz",
         "needsAuth": true,
-        "sha256": "81502a9662677a8442caecf0bdcbe3b2670d93c0e4a8e91694bece4b76523105",
+        "sha256": "ac5e302a5ecd1c6933e4bfd861a7bb4c2539c0599cb717824da282f92937e528",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.27/expansion/linux64",
-        "version": "2.1.27"
+        "url": "https://factorio.com/get-download/2.1.28/expansion/linux64",
+        "version": "2.1.28"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.25.tar.xz",
-          "factorio-space-age_linux_2.1.25.tar.xz"
+          "factorio-space-age_linux64_2.1.28.tar.xz",
+          "factorio-space-age_linux_2.1.28.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.25.tar.xz",
+        "name": "factorio_expansion_x64-2.1.28.tar.xz",
         "needsAuth": true,
-        "sha256": "63993da262512778302d60a0ef336e79e257be55198bdc132b6d39f8097a7190",
+        "sha256": "ac5e302a5ecd1c6933e4bfd861a7bb4c2539c0599cb717824da282f92937e528",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.25/expansion/linux64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.28/expansion/linux64",
+        "version": "2.1.28"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.27.tar.xz",
-          "factorio-headless_linux_2.1.27.tar.xz",
-          "factorio_headless_x64_2.1.27.tar.xz"
+          "factorio-headless_linux64_2.1.28.tar.xz",
+          "factorio-headless_linux_2.1.28.tar.xz",
+          "factorio_headless_x64_2.1.28.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.27.tar.xz",
+        "name": "factorio_headless_x64-2.1.28.tar.xz",
         "needsAuth": false,
-        "sha256": "a7e7741c623100edb9978887aa0c4d8512e7aeddfe7dd8f7373c2955bb5672af",
+        "sha256": "5f207455970c4cfb9eee40c258c08122c7544a2b1f2bcf9d02bb94d901c33cbb",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.27/headless/linux64",
-        "version": "2.1.27"
+        "url": "https://factorio.com/get-download/2.1.28/headless/linux64",
+        "version": "2.1.28"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.25.tar.xz",
-          "factorio-headless_linux_2.1.25.tar.xz",
-          "factorio_headless_x64_2.1.25.tar.xz"
+          "factorio-headless_linux64_2.1.28.tar.xz",
+          "factorio-headless_linux_2.1.28.tar.xz",
+          "factorio_headless_x64_2.1.28.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.25.tar.xz",
+        "name": "factorio_headless_x64-2.1.28.tar.xz",
         "needsAuth": false,
-        "sha256": "78da2f5aa99e9e0af7586d6bf82c04aae91165d53036720dabb26e855688f3ae",
+        "sha256": "5f207455970c4cfb9eee40c258c08122c7544a2b1f2bcf9d02bb94d901c33cbb",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.25/headless/linux64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.28/headless/linux64",
+        "version": "2.1.28"
       }
     }
   }
