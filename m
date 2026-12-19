From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] electron_43-bin: 43.8.12 -> 43.10.1
Date: Sat, 19 Dec 2026 17:26:56 +0000
Message-ID: <604736.patch.8d8cf6b1b17a@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/8d8cf6b1b17af9726070d7aa83d7bfdc8e9919c7
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219172656.Zxa-yNwvSd1Ng4yFBSmcAtUbedkRtZQn10HnsaJB2fs@z>

- Changelog: https://github.com/electron/electron/releases/tag/v43.10.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.12...v43.10.1
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 6027dc4ed829..cce9e815d401 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -11,13 +11,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "d48d1b50bb4afa3e96991c350cff5ef0d493731456b13c003bc4f354f5909dcb",
-            "aarch64-linux": "cccd700ca1ab77b7432752405b52ec11aee4c01295eb76d40857144127e7a908",
-            "armv7l-linux": "59f3fab2c6bf2050f428291d9534822eab9bbe47bacd5cf4d1df7ab765094f03",
-            "headers": "0l9b3mbr75y5vk6sr6czir26qz3vh2avrhjhmqxqrwfbifvvd16a",
-            "x86_64-linux": "737419891e0a749488c854db5d3b47f46ae128355566b5e7b916dd030c631663"
+            "aarch64-darwin": "6f5c559b4ff713dbb87b38c28b128a2f26b824041bf1188ea8fa41f5188598ba",
+            "aarch64-linux": "40c40c322ac1560986ba030861feb91d52e24f163e7b46fd5bbab96ef5c13e23",
+            "armv7l-linux": "598b2f64219a928ebe2f73429fad4dfbbed1c0d03e9339d543ffa87236eaa5dd",
+            "headers": "1r5pnviysxiijjnm2sis92f3v9gn6a33p42in8c754hmx3kvjqvq",
+            "x86_64-linux": "37e0737659a90feef9e005fd19a04a2745871e2e0ce019a949acc43f9e41cfbf"
         },
-        "version": "43.8.12"
+        "version": "43.10.1"
     },
     "44": {
         "hashes": {
