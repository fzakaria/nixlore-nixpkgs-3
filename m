From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pylibacl: add phanirithvij as maintainer
Date: Fri, 18 Dec 2026 08:54:52 +0000
Message-ID: <604107.patch.b8525eac663e@nixpkgs.nixlore.dev>
In-Reply-To: <604107@nixpkgs.nixlore.dev>
References: <604107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604107/commits/b8525eac663e89dae9ad0f3eb3217e2076b6f8dd
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/pylibacl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pylibacl/default.nix b/pkgs/development/python-modules/pylibacl/default.nix
index b63713b304da..856c79bf2438 100644
--- a/pkgs/development/python-modules/pylibacl/default.nix
+++ b/pkgs/development/python-modules/pylibacl/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage (finalAttrs: {
       It can be used to query, list, add, and remove ACLs from files and directories under operating systems that support them.
     '';
     license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ phanirithvij ];
   };
 })
