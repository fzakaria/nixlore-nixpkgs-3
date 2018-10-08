From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ansible_2_6: 2.6.2 -> 2.6.7
Date: Mon, 08 Oct 2018 22:17:57 +0000
Message-ID: <48082.patch.e63509a651d1@nixpkgs.nixlore.dev>
In-Reply-To: <48082@nixpkgs.nixlore.dev>
References: <48082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48082/commits/e63509a651d1ecac2ab712cbc9b7e7c00ed96cbd
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index b3abd230b74a..9ed4b36f20b8 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -58,8 +58,8 @@ in rec {
   };
 
   ansible_2_6 = generic {
-    version = "2.6.2";
-    sha256  = "1y5gd9h641p6pphwd7j99yyqglyj23rkmid7wgzk62611754qzkl";
+    version = "2.6.7";
+    sha256  = "10pakw9k9wd3cy1qk3ah2253ph7c7h3qzpal4k0s5lschzgy2fh0";
   };
 
   ansible2 = ansible_2_6;
