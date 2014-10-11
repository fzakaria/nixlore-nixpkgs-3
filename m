From: "stewart" <stewart@chaatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removed shebang in builder.sh
Date: Sat, 11 Oct 2014 19:07:50 +0000
Message-ID: <4478.patch.ebef56e2e288@nixpkgs.nixlore.dev>
In-Reply-To: <4478@nixpkgs.nixlore.dev>
References: <4478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4478/commits/ebef56e2e288f3c8a5434219e007202d2663314c
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mozart/builder.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/mozart/builder.sh b/pkgs/development/compilers/mozart/builder.sh
index 90eb3092db4a..58fe9a8effea 100644
--- a/pkgs/development/compilers/mozart/builder.sh
+++ b/pkgs/development/compilers/mozart/builder.sh
@@ -1,5 +1,3 @@
-#!/bin/bash
-
 source $stdenv/setup
 
 echo "unpacking $src..."
