From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] electron-source.electron_44: 44.11.5 -> 44.13.3
Date: Tue, 22 Dec 2026 13:38:14 +0000
Message-ID: <605982.patch.01fd8fc9fa7f@nixpkgs.nixlore.dev>
In-Reply-To: <605982@nixpkgs.nixlore.dev>
References: <605982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605982/commits/01fd8fc9fa7f2bc03984450f9e0e7996cc75a33f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.13.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.5...v44.13.3

(cherry picked from commit 62e31b29b824d4eb0b694985338fdff6f022ba18)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 64a3c81e77b2..2f5ce039ea3d 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1511,10 +1511,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-IJXQfTVX2MZKl53A+/2jUGPt6soJcXrBw2UCH0uYzCQ=",
+                    "hash": "sha256-eDjGhMwcl9xbS1PgXqrUBFOvaejl1Z7F8urUhvH1eOA=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.11.5"
+                    "tag": "v44.13.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1864,10 +1864,10 @@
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
@@ -2923,8 +2923,8 @@
             }
         },
         "modules": "149",
-        "node": "24.22.3",
-        "version": "44.11.5"
+        "node": "24.24.0",
+        "version": "44.13.3"
     },
     "45": {
         "chrome": "156.0.8078.100",
