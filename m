From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] libcap: add license
Date: Thu, 02 Aug 2018 14:35:02 +0000
Message-ID: <44358.patch.28905e828ae5@nixpkgs.nixlore.dev>
In-Reply-To: <44358@nixpkgs.nixlore.dev>
References: <44358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44358/commits/28905e828ae5c12a3b0fb97072a7ca7dcbdea67a
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see issue #43716
---
 pkgs/os-specific/linux/libcap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/libcap/default.nix b/pkgs/os-specific/linux/libcap/default.nix
index 8248a628f0ac..a7e8894ccfef 100644
--- a/pkgs/os-specific/linux/libcap/default.nix
+++ b/pkgs/os-specific/linux/libcap/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Library for working with POSIX capabilities";
     platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.bsd3;
   };
 }
