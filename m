From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_6_18: 6.18.70 -> 6.18.71
Date: Wed, 23 Dec 2026 11:22:55 +0000
Message-ID: <606362.patch.e4b43ac1b30c@nixpkgs.nixlore.dev>
In-Reply-To: <606362@nixpkgs.nixlore.dev>
References: <606362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606362/commits/e4b43ac1b30ca00029efb848642d50dbaf58a689
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d61444cdc7b579618d72e9603200f9ede617034)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 85198a0df904..88bea95f31b1 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -20,8 +20,8 @@
         "lts": true
     },
     "6.18": {
-        "version": "6.18.70",
-        "hash": "sha256-kiJhgLKuu5KlDnGEL4TZTQMqxbvKOK27n9l13eukwxw=",
+        "version": "6.18.71",
+        "hash": "sha256-0RyBFHxixeeUl6WyHFPhV8x2/8p2i2d/UthDNmSJZTY=",
         "lts": true
     },
     "7.3": {
