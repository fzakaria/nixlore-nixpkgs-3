From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] electron-source.electron_44: 44.11.5 -> 44.13.3
Date: Sat, 19 Dec 2026 17:26:54 +0000
Message-ID: <604736.patch.fd7e4f3fcf8e@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/fd7e4f3fcf8e3d7b6b6b032f98d75ecdc3898078
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.13.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.5...v44.13.3
---
 pkgs/development/tools/electron/info.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 8bab4e49e6ea..fa915652c0c0 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1462,8 +1462,8 @@
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-//r8o/F25Pea3vr8QwQBOJHmZ4/f1VeXxffMx0amy5E=",
-                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $(find $out/media/test/data -mindepth 1 -maxdepth 1 ! -name README.md ! -name trun_overflow.mp4); ",
+                    "hash": "sha256-7xHMDW7T9U1mxXzulkreT+nnYa/S6oR0DUCWWXd0iKE=",
+                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
                     "tag": "152.0.7977.169",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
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
