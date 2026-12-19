From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] electron_44-bin: 44.11.5 -> 44.13.3
Date: Sat, 19 Dec 2026 17:26:58 +0000
Message-ID: <604736.patch.6815e0965d90@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/6815e0965d90301e173edf57ac463a5fb897cfae
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219172658.Elkr6o_e7AaSc5Iu8of36-3P1GbmxKKN_2tCXHVtUc4@z>

- Changelog: https://github.com/electron/electron/releases/tag/v44.13.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.5...v44.13.3
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index cce9e815d401..4cc214b54bc1 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -21,12 +21,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "0bed9868a3074ec80af72d15c022a17e74aec52bd7057d207f33d48a6bf0f43b",
-            "aarch64-linux": "0bf637f2cecbd000a158d25b956b7982e30fd720a7537084f024a1a367f6cb11",
-            "headers": "0vglfs8rjswbyl31fskf8i0m30ivfnvaq20k2gwfn008a4jnd5xs",
-            "x86_64-linux": "765b846228245704d7796aaa8621b753cc5bbb9aec8d7ccd32c5fc268aa0348a"
+            "aarch64-darwin": "ec1389a42e478861756d7d5d3ff57c32ae91ba925d364d6e3df1719fdef56ca6",
+            "aarch64-linux": "a9c55e445ee628367439ce7e958d8ad391207d4fa81f7ba631c0eedded9e147e",
+            "headers": "1qc7zk070xjrifc5xb0yznm6ni7smciyswjv1abjnqdq0yh1ll7s",
+            "x86_64-linux": "a0d99f3d753967b721265ecdd6d53ce57877604add9e63e345559a22e5d28bf2"
         },
-        "version": "44.11.5"
+        "version": "44.13.3"
     },
     "45": {
         "hashes": {
