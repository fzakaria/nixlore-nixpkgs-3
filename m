From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_6_6: 6.6.166 -> 6.6.167
Date: Wed, 30 Dec 2026 14:06:11 +0000
Message-ID: <609447.patch.ccab726a45ba@nixpkgs.nixlore.dev>
In-Reply-To: <609447@nixpkgs.nixlore.dev>
References: <609447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609447/commits/ccab726a45ba45ffd69d2982eef158860743bb97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7acfd1458a3463f733910eef565d4a557c742bba)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index b5f12d17694f..1a0d0b3f222e 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -10,8 +10,8 @@
         "lts": true
     },
     "6.6": {
-        "version": "6.6.166",
-        "hash": "sha256-uHEWJ6tUtbuB9iElodgRuTVkCCIVG2+k6eJZgULpdOg=",
+        "version": "6.6.167",
+        "hash": "sha256-lKKIW747XXqnCTazaCvKC7jQASQm2IqTvFF6uctDHCk=",
         "lts": true
     },
     "6.12": {
