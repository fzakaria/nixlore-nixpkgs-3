From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add mt-caret as maintainer
Date: Tue, 25 Apr 2017 06:46:44 +0000
Message-ID: <25202.patch.c30a9acb16d6@nixpkgs.nixlore.dev>
In-Reply-To: <25202@nixpkgs.nixlore.dev>
References: <25202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25202/commits/c30a9acb16d66e278c582814ab3a48ed04c0a858
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/3to2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/3to2/default.nix b/pkgs/development/python-modules/3to2/default.nix
index 0aec53aed322..4941db3c9964 100644
--- a/pkgs/development/python-modules/3to2/default.nix
+++ b/pkgs/development/python-modules/3to2/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     homepage = https://bitbucket.org/amentajo/lib3to2;
     description = "Refactors valid 3.x syntax into valid 2.x syntax, if a syntactical conversion is possible";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mt-caret ];
   };
 }
