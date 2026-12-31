From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lxml: add dotlambda to maintainers
Date: Thu, 31 Dec 2026 16:49:46 +0000
Message-ID: <609898.patch.9e106e6a8919@nixpkgs.nixlore.dev>
In-Reply-To: <609898@nixpkgs.nixlore.dev>
References: <609898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609898/commits/9e106e6a8919d91e5496256ea8de5ff5f82dddef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 280f27f3b276ece55daf3d7ab6d9b0cca5dc93a7)
---
 pkgs/development/python-modules/lxml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
index 46a1634fd87c..3af5e959e965 100644
--- a/pkgs/development/python-modules/lxml/default.nix
+++ b/pkgs/development/python-modules/lxml/default.nix
@@ -62,6 +62,6 @@ buildPythonPackage (finalAttrs: {
     description = "Pythonic binding for the libxml2 and libxslt libraries";
     homepage = "https://lxml.de";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.dotlambda ];
   };
 })
