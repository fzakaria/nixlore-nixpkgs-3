From: "Eric Ren" <546296+rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add rencire
Date: Mon, 15 Apr 2019 01:38:19 +0000
Message-ID: <59547.patch.89e22fcca80d@nixpkgs.nixlore.dev>
In-Reply-To: <59547@nixpkgs.nixlore.dev>
References: <59547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59547/commits/89e22fcca80d7d7d30e199a2967abf7f9c8f62c7
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 5 +++++
 pkgs/misc/base16-shell-preview/default.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de8d00f94337..3830062cde5e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4031,6 +4031,11 @@
     github = "renatoGarcia";
     name = "Renato Garcia";
   };
+  rencire = {
+    email = "546296+rencire@users.noreply.github.com";
+    github = "rencire";
+    name = "Eric Ren";
+  };
   renzo = {
     email = "renzocarbonara@gmail.com";
     github = "k0001";
diff --git a/pkgs/misc/base16-shell-preview/default.nix b/pkgs/misc/base16-shell-preview/default.nix
index b1f79833d7a1..72b7de3b9a27 100644
--- a/pkgs/misc/base16-shell-preview/default.nix
+++ b/pkgs/misc/base16-shell-preview/default.nix
@@ -18,6 +18,6 @@ python3Packages.buildPythonApplication rec {
     description = "Browse and preview Base16 Shell themes in your terminal";
     homepage = https://github.com/nvllsvm/base16-shell-preview;
     license = licenses.mit;
-    maintainers = [];
+    maintainers = [ maintainers.rencire ];
   };
 }
