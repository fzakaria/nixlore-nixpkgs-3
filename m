From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] mercurial: 7.2.2 -> 7.2.4
Date: Thu, 24 Dec 2026 09:41:07 +0000
Message-ID: <606832.patch.e2d33bacc1d5@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/e2d33bacc1d5ae4bfc7c292fb74926c540c652cf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094107.SqssDD5t_K5WGcB5dJptA2PLqlEtTZKMgzuPjo0QNUM@z>

(cherry picked from commit 1d6d659406482b79b52627c1339c22cae4480210)
---
 pkgs/by-name/me/mercurial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 9f95b0a2bc52..9b57fc411e86 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -43,11 +43,11 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mercurial${lib.optionalString fullBuild "-full"}";
-  version = "7.2.2";
+  version = "7.2.4";
 
   src = fetchurl {
     url = "https://mercurial-scm.org/release/mercurial-${finalAttrs.version}.tar.gz";
-    hash = "sha256-8uyOfu7wUAWRcG03RVXwzrEYgiBo51+jsyvgfdIYT2w=";
+    hash = "sha256-hYOeDznmy4k6iJMqo272YXWfPFxd5FUa0mvZ31PLcaI=";
   };
 
   pyproject = false;
