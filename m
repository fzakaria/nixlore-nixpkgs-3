From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Register psqueues and slack-api package
Date: Thu, 08 Jan 2015 18:33:04 +0000
Message-ID: <5646.patch.0b8ca844a5d8@nixpkgs.nixlore.dev>
In-Reply-To: <5646@nixpkgs.nixlore.dev>
References: <5646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5646/commits/0b8ca844a5d85cddf754aa00d9194b411e7fab66
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 6c0dda9c20cd..ddea63d55c0e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2144,6 +2144,8 @@ in {
 
   PSQueue = callPackage ../development/libraries/haskell/PSQueue {};
 
+  psqueues = callPackage ../development/libraries/haskell/psqueues {};
+
   publicsuffixlist = callPackage ../development/libraries/haskell/publicsuffixlist {};
 
   pureMD5 = callPackage ../development/libraries/haskell/pureMD5 {};
@@ -2364,6 +2366,8 @@ in {
 
   skein = callPackage ../development/libraries/haskell/skein {};
 
+  slackApi = callPackage ../development/libraries/haskell/slack-api {};
+
   smallcheck = callPackage ../development/libraries/haskell/smallcheck {};
 
   smtLib = callPackage ../development/libraries/haskell/smtLib {};
