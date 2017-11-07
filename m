From: "Raphael Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nox: add license information: MIT
Date: Tue, 07 Nov 2017 11:02:53 +0000
Message-ID: <31352.patch.0c1b874e2b6d@nixpkgs.nixlore.dev>
In-Reply-To: <31352@nixpkgs.nixlore.dev>
References: <31352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31352/commits/0c1b874e2b6df3656abc90e50475b8e61c20dcb1
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nox was licensed under MIT License
since at least 0.0.2. See
https://github.com/madjar/nox/commit/b7e084a7c507aff4c56afb4d719eefb142393d1a
---
 pkgs/tools/package-management/nox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nox/default.nix b/pkgs/tools/package-management/nox/default.nix
index 2930e6fdce23..58dee3002302 100644
--- a/pkgs/tools/package-management/nox/default.nix
+++ b/pkgs/tools/package-management/nox/default.nix
@@ -23,6 +23,7 @@ pythonPackages.buildPythonPackage rec {
     homepage = https://github.com/madjar/nox;
     description = "Tools to make nix nicer to use";
     maintainers = [ lib.maintainers.madjar ];
+    license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
 }
