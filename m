From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ansible_2_5: 2.5.2 -> 2.5.11
Date: Sat, 03 Nov 2018 16:09:09 +0000
Message-ID: <49697.patch.fba092f2388e@nixpkgs.nixlore.dev>
In-Reply-To: <49697@nixpkgs.nixlore.dev>
References: <49697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49697/commits/fba092f2388e0e32750f36b3de1370ca9420f9fd
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de8a3e3125baddc22ef0472ca941b49acf5ca8fd)
---
 pkgs/tools/admin/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index 11671aba633d..72243d923560 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -51,8 +51,8 @@ in rec {
   };
 
   ansible_2_5 = generic {
-    version = "2.5.2";
-    sha256  = "1r9sq30xz3jrvx6yqssj5wmkml1f75rx1amd7g89f3ryngrq6m59";
+    version = "2.5.11";
+    sha256  = "07rhgkl3a2ba59rqh9pyz1p661gc389shlwa2sw1m6wwifg4lm24";
   };
 
   ansible_2_6 = generic {
