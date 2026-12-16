From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui: 8.12.48 -> 8.12.50 (darwin only)
Date: Wed, 16 Dec 2026 20:20:30 +0000
Message-ID: <603391.patch.74d998103fb8@nixpkgs.nixlore.dev>
In-Reply-To: <603391@nixpkgs.nixlore.dev>
References: <603391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603391/commits/74d998103fb805863f5cbfbb82d6624553762f3a
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/sources.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index fe2d34e6e499..cc977b5d80b7 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -14,15 +14,15 @@
       }
     },
     "darwin": {
-      "version": "8.12.48",
+      "version": "8.12.50",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.48-x86_64.zip",
-          "hash": "sha256-fyCyrArprTdAc1PL39OGKrS9euM/GrZPraqwKv6EH9w="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.50-x86_64.zip",
+          "hash": "sha256-hTBLqwvQRGC68tYITzp/pts625bgfLaLFnXj4d/WzMM="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.48-aarch64.zip",
-          "hash": "sha256-x8X1aaBIc9MrdB2C0BAWTu9eONDJLiC1ON3DLJbcStI="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.50-aarch64.zip",
+          "hash": "sha256-cYrQBLyQR+Xwmz4+8BM/+w7QGV8lBAA/YyTJuAogVfM="
         }
       }
     }
