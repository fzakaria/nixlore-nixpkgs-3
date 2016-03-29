From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] eclipse-scala-sdk: fix typo in package name
Date: Tue, 29 Mar 2016 14:52:50 +0000
Message-ID: <14301.patch.b604d217d3c2@nixpkgs.nixlore.dev>
In-Reply-To: <14301@nixpkgs.nixlore.dev>
References: <14301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14301/commits/b604d217d3c267d8fa7d87537bc2cf93b557b583
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change underscore to hyphen.

(cherry picked from commit ee0dc911579bdebb9c75a58727ba52c896ae8e79)
---
 pkgs/applications/editors/eclipse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index e9ffe8babad1..815e092c9d5b 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -47,7 +47,7 @@ rec {
   eclipse_sdk_36 = eclipse-sdk-36; # backward compatibility, added 2016-01-30
 
   eclipse-scala-sdk-40 = buildEclipse {
-    name = "eclipse-scala_sdk-4.0.0";
+    name = "eclipse-scala-sdk-4.0.0";
     description = "Eclipse IDE for Scala Developers";
     src =
       if stdenv.system == "x86_64-linux" then
