From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intellij-idea: 2026.3.1 -> 2026.3.2
Date: Tue, 29 Dec 2026 17:42:48 +0000
Message-ID: <609036.patch.d536f073745a@nixpkgs.nixlore.dev>
In-Reply-To: <609036@nixpkgs.nixlore.dev>
References: <609036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609036/commits/d536f073745aaeb72f743f36490f762232423195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses the following CVEs:

- CVE-2026-152680
- CVE-2026-152683

(cherry picked from commit 3e46c99cd4b08868d30d00a9cc312c835651d785)
---
 pkgs/by-name/in/intellij-idea/version.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/intellij-idea/version.json b/pkgs/by-name/in/intellij-idea/version.json
index 5c1aa82d8509..da4149cae6b0 100644
--- a/pkgs/by-name/in/intellij-idea/version.json
+++ b/pkgs/by-name/in/intellij-idea/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.3.1",
-  "buildNumber": "263.8311.190",
+  "version": "2026.3.2",
+  "buildNumber": "263.9005.84",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/idea/ideaIU-2026.3.1.tar.gz",
-      "hash": "sha256-TH0mvZJB4Yj2pBnCLSLOCFEP0KdpSJVzYmmHvtFepPU="
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.3.2.tar.gz",
+      "hash": "sha256-wZRhZZ3AfsWBy05DuK0YSaQkK9kLV0OVGHdIzB6HkHA="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/idea/ideaIU-2026.3.1-aarch64.tar.gz",
-      "hash": "sha256-vvXf0jJGTw0KhyzlIOxHPooLFvqp5u0jFhDXPY9YxTg="
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.3.2-aarch64.tar.gz",
+      "hash": "sha256-SrRm2KZW13CY5hSFRfcOA6YnlN81ZRIAOwO3PYYg1qQ="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/idea/ideaIU-2026.3.1-aarch64.dmg",
-      "hash": "sha256-idjCHqQCK7l/SRy4vsI+TfIpC9nOu0FZGyym6UbybTA="
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.3.2-aarch64.dmg",
+      "hash": "sha256-8K21j8+b8RX41cBmaE206EBYsIQFXo0+cFj9bNonYbo="
     }
   }
 }
