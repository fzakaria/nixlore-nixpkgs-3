From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui: 8.12.48 -> 8.12.50 (linux only)
Date: Tue, 15 Dec 2026 18:53:20 +0000
Message-ID: <602904.patch.d3074e6196a7@nixpkgs.nixlore.dev>
In-Reply-To: <602904@nixpkgs.nixlore.dev>
References: <602904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602904/commits/d3074e6196a759c5c39864e00685d688f8893289
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/sources.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index 26d774d656d4..fe2d34e6e499 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -1,15 +1,15 @@
 {
   "stable": {
     "linux": {
-      "version": "8.12.48",
+      "version": "8.12.50",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.48.x64.tar.gz",
-          "hash": "sha256-1KEy6qGqHd5tgTfMvlTzp3m/U8qnNQiCfjS4idA2yOI="
+          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.50.x64.tar.gz",
+          "hash": "sha256-052Hgx0lTaQXqC1JByHfY85uYWCcLMVsmcqMnrcUYm8="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.12.48.arm64.tar.gz",
-          "hash": "sha256-5fY30TmQotXyq7dV2HLUJRJPJhmIQB/dUpm+OthxbZ4="
+          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.12.50.arm64.tar.gz",
+          "hash": "sha256-ldwMyhk5QjO7O8rlHpCB8cf+x8eZh0LaisyCnK4G6Vw="
         }
       }
     },
