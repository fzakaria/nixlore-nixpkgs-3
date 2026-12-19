From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linux_6_12: 6.12.122 -> 6.12.123
Date: Sat, 19 Dec 2026 14:20:19 +0000
Message-ID: <604680.patch.f3edf073e499@nixpkgs.nixlore.dev>
In-Reply-To: <604680@nixpkgs.nixlore.dev>
References: <604680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604680/commits/f3edf073e49908b1596b4bb64915adea04974a74
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bd7825fa78cc0e521765d36653b2760f2fbc882)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index fd3f576cd09a..82d5d40d4bd7 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -15,8 +15,8 @@
         "lts": true
     },
     "6.12": {
-        "version": "6.12.122",
-        "hash": "sha256-mZbbsnFX836tFrSdZP71QKWknocWWusSndCI0d/Bjzo=",
+        "version": "6.12.123",
+        "hash": "sha256-OS5Pdv+ccO+r9NxtNe00CTS4uMWOHAL+jhnFPYQtN9U=",
         "lts": true
     },
     "6.18": {
