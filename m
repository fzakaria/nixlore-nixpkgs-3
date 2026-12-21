From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papermc: 26.4-58 -> 26.4.1-81
Date: Mon, 21 Dec 2026 08:05:39 +0000
Message-ID: <605380.patch.3756e4ead26b@nixpkgs.nixlore.dev>
In-Reply-To: <605380@nixpkgs.nixlore.dev>
References: <605380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605380/commits/3756e4ead26b2b5d3db6b3de1c14684590a31ea3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papermc/versions.json | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pa/papermc/versions.json b/pkgs/by-name/pa/papermc/versions.json
index 8fd222c019ae..1c081d88d8cb 100644
--- a/pkgs/by-name/pa/papermc/versions.json
+++ b/pkgs/by-name/pa/papermc/versions.json
@@ -1,14 +1,20 @@
 {
+    "26.4.1": {
+        "hash": "sha256-T7Q1DxsPGaqzsPBGe38MJgey0U9LKSC4YF7vNbLCjiA=",
+        "version": "26.4.1-81",
+        "url": "https://fill-data.papermc.io/v1/objects/4fb4350f1b0f19aab3b0f0467b7f0c2607b2d14f4b2920b8605eef35b2c28e20/paper-26.4.1-81.jar",
+        "javaVersion": 25
+    },
     "26.4": {
-        "hash": "sha256-OV3VdSpfMn9jrYWB/ha6cUU5U0KiJtzKpMGmyCBqqyY=",
-        "version": "26.4-58",
-        "url": "https://fill-data.papermc.io/v1/objects/395dd5752a5f327f63ad8581fe16ba7145395342a226dccaa4c1a6c8206aab26/paper-26.4-58.jar",
+        "hash": "sha256-eO/TRDS9286Cx5aypYKezr4afvliYOy2bTgODaXGnd0=",
+        "version": "26.4-71",
+        "url": "https://fill-data.papermc.io/v1/objects/78efd34434bddbce82c796b2a5829ecebe1a7ef96260ecb66d380e0da5c69ddd/paper-26.4-71.jar",
         "javaVersion": 25
     },
     "26.3": {
-        "hash": "sha256-Innk4HEgZ5yIR+7iRWWzdJS4GJt/2fM3Z6N1fy8EE2Q=",
-        "version": "26.3-273",
-        "url": "https://fill-data.papermc.io/v1/objects/2279e4e07120679c8847eee24565b37494b8189b7fd9f33767a3757f2f041364/paper-26.3-273.jar",
+        "hash": "sha256-ex7eB+zQet6jtvofZDik4Fya14hDBvn5FSnnAr5mxCU=",
+        "version": "26.3-277",
+        "url": "https://fill-data.papermc.io/v1/objects/7b1ede07ecd07adea3b6fa1f6438a4e05c9ad7884306f9f91529e702be66c425/paper-26.3-277.jar",
         "javaVersion": 25
     },
     "26.2": {
@@ -30,9 +36,9 @@
         "javaVersion": 25
     },
     "1.21.11": {
-        "hash": "sha256-X/70Ze7rXyo8I6JEGdl8Ua/X27SSP/Qt+aP1i7ocz7o=",
-        "version": "1.21.11-132",
-        "url": "https://fill-data.papermc.io/v1/objects/5ffef465eeeb5f2a3c23a24419d97c51afd7dbb4923ff42df9a3f58bba1ccfba/paper-1.21.11-132.jar",
+        "hash": "sha256-Kx4RwDjU6kTXkyw7vQDEGxIPflt4JN0Aj9xN0Y5ejbE=",
+        "version": "1.21.11-133",
+        "url": "https://fill-data.papermc.io/v1/objects/2b1e11c038d4ea44d7932c3bbd00c41b120f7e5b7824dd008fdc4dd18e5e8db1/paper-1.21.11-133.jar",
         "javaVersion": 21
     },
     "1.21.10": {
