From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress: 53.17 -> 53.18
Date: Sat, 19 Dec 2026 01:47:39 +0000
Message-ID: <604472.patch.9bef386a87fa@nixpkgs.nixlore.dev>
In-Reply-To: <604472@nixpkgs.nixlore.dev>
References: <604472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604472/commits/9bef386a87fa4653fd1b69d6644903f03bef565f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 2879821019709756df562a65934c1c3e80d277c2)
---
 pkgs/by-name/dw/dwarf-fortress/df.lock.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/dw/dwarf-fortress/df.lock.json b/pkgs/by-name/dw/dwarf-fortress/df.lock.json
index 8508cdeb5abf..7f161955521d 100644
--- a/pkgs/by-name/dw/dwarf-fortress/df.lock.json
+++ b/pkgs/by-name/dw/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.17",
+      "linux": "53.18",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.17": {
+      "53.18": {
         "df": {
-          "version": "53.17",
+          "version": "53.18",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_17_linux.tar.bz2",
-              "outputHash": "sha256-htvyAwgF+JHos+m00N5AWrwcR3s0PSlZ7l8gW3m2nKM="
+              "url": "https://www.bay12games.com/dwarves/df_53_18_linux.tar.bz2",
+              "outputHash": "sha256-MM3EkvgkhucY7xPY4vxRonLLafwYB/Ys+N89jxug4zw="
             }
           }
         },
         "hack": {
-          "version": "53.17-r1",
+          "version": "53.18-r1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.17-r1",
-            "outputHash": "sha256-DwRo0hwHLZBNc8XyXpODF/8YoONi+arPwejIWtEHbPk="
+            "revision": "53.18-r1",
+            "outputHash": "sha256-0xr8fi8LnlYfoFm3NeOs+Qq5d6J8og19OnhSxoJvpaY="
           },
-          "xmlRev": "611369f12c5f214e0f8114900398ba74e8a2dd2f"
+          "xmlRev": "ba7ae3577478a7adbf82a466dc32f5fe9195e5c3"
         }
       },
       "52.05": {
