From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simp_le: Restricting to platforms.linux
Date: Sat, 04 Aug 2018 20:05:03 +0000
Message-ID: <44469.patch.fb26b73f1108@nixpkgs.nixlore.dev>
In-Reply-To: <44469@nixpkgs.nixlore.dev>
References: <44469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44469/commits/fb26b73f1108e852b225107728f5e36ac00f48ba
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/simp_le/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index 9d7e7c8c8d92..5ad73d1ce7a0 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -29,6 +29,6 @@ pythonPackages.buildPythonApplication rec {
     description = "Simple Let's Encrypt client";
     license = licenses.gpl3;
     maintainers = with maintainers; [ gebner makefu ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }
