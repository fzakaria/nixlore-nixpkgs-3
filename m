From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_6_6: 6.6.166 -> 6.6.167
Date: Wed, 30 Dec 2026 14:05:59 +0000
Message-ID: <609446.patch.ecff50ffdc20@nixpkgs.nixlore.dev>
In-Reply-To: <609446@nixpkgs.nixlore.dev>
References: <609446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609446/commits/ecff50ffdc20320819f01d8069865e30b11881c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7acfd1458a3463f733910eef565d4a557c742bba)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 995dfe19a5bf..6423c6042438 100644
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
