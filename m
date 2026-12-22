From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] electron-source.electron_43: 43.8.12 -> 43.10.1
Date: Tue, 22 Dec 2026 13:38:13 +0000
Message-ID: <605982.patch.115ab6a4463e@nixpkgs.nixlore.dev>
In-Reply-To: <605982@nixpkgs.nixlore.dev>
References: <605982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605982/commits/115ab6a4463eaf98c424477e206ab9994c74b261
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.10.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.12...v43.10.1

(cherry picked from commit 8ded720b5d82fae3f5bbfe00eece902e099efd55)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 703e627d02f1..64a3c81e77b2 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -64,10 +64,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-3NL8pjkPZNLHbACpeDmMd9fDcXdAlH/f1pSG32WLxqY=",
+                    "hash": "sha256-wzCPVp5PzyzmRRhG+VN1T0kIAK7kvQ/LSOXkzCmvopw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.12"
+                    "tag": "v43.10.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -409,10 +409,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-I+ArwuoobibS6JxQ1tTP63B8e7yrv6xqp+R+GXs7NOE=",
+                    "hash": "sha256-4lFl/xQThH/O0PclUaBKoUAkAh5d+n6PAzpk0A1LImc=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.22.1"
+                    "tag": "v24.24.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1443,8 +1443,8 @@
             }
         },
         "modules": "148",
-        "node": "24.22.1",
-        "version": "43.8.12"
+        "node": "24.24.0",
+        "version": "43.10.1"
     },
     "44": {
         "chrome": "152.0.7977.169",
