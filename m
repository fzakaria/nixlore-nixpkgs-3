From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] datagrip: 2026.3.0.1 -> 2026.3.2
Date: Wed, 23 Dec 2026 21:29:33 +0000
Message-ID: <606647.patch.c88c23cc8e0b@nixpkgs.nixlore.dev>
In-Reply-To: <606647@nixpkgs.nixlore.dev>
References: <606647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606647/commits/c88c23cc8e0bb5c9a1e4044cf765a439fea774f6
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses the following CVEs:

- CVE-2026-154229
- CVE-2026-152687
- CVE-2026-152702
---
 pkgs/by-name/da/datagrip/version.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/da/datagrip/version.json b/pkgs/by-name/da/datagrip/version.json
index c788b4b4613a..4807187f977e 100644
--- a/pkgs/by-name/da/datagrip/version.json
+++ b/pkgs/by-name/da/datagrip/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.3.0.1",
-  "buildNumber": "263.7307.336",
+  "version": "2026.3.2",
+  "buildNumber": "263.9005.88",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.0.1.tar.gz",
-      "hash": "sha256-WLamC3kfTlm7J+yS7UsJgVpyxUhipFZ0m5Yzrmh5V7c="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.2.tar.gz",
+      "hash": "sha256-Ba23J6jo/A7XRsDimRUAvDLvKNUmoFAYEK6E2PI+mT4="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.0.1-aarch64.tar.gz",
-      "hash": "sha256-grjwZ+luYH+QGJvAaJWQGkGVbUT8UNwC2ZlMTyhOtKc="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.2-aarch64.tar.gz",
+      "hash": "sha256-LKXUlCUl2tM6rZ3ZxGPziJW0zWLyPTZZ8S+ri04knPY="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.0.1-aarch64.dmg",
-      "hash": "sha256-pge/YltUumhGq9w7UCGnODEHB7sayk2V5q8YV+8NAvg="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.2-aarch64.dmg",
+      "hash": "sha256-m9phfhFi9zS59ezFxg6okBTc+dJhhE+MOnbuZngyDQI="
     }
   }
 }
