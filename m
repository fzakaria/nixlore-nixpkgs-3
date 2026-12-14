From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linux_6_6: 6.6.164 -> 6.6.165
Date: Mon, 14 Dec 2026 22:18:54 +0000
Message-ID: <602518.patch.0129f9f8698b@nixpkgs.nixlore.dev>
In-Reply-To: <602518@nixpkgs.nixlore.dev>
References: <602518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602518/commits/0129f9f8698bf15ad9e2102ed165d065bb629079
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a285a4feba5f6d196486d6e1d14e48437bab5706)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 753038c50abc..e5cbc2028c46 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -10,8 +10,8 @@
         "lts": true
     },
     "6.6": {
-        "version": "6.6.164",
-        "hash": "sha256-7DNv+jvqV1Y7bviA97LE+jSx7LPpmg+lxw4vUJERGqk=",
+        "version": "6.6.165",
+        "hash": "sha256-2EPnv4PdqVL9NjDz7KkBMImMlnJ6+IAerxK1sn1rTQg=",
         "lts": true
     },
     "6.12": {
