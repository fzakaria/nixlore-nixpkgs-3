From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] libunibreak: 8.0 -> 8.0.1
Date: Wed, 11 Nov 2026 14:39:13 +0000
Message-ID: <586752.patch.9a91dfd95294@nixpkgs.nixlore.dev>
In-Reply-To: <586752@nixpkgs.nixlore.dev>
References: <586752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586752/commits/9a91dfd952942e8d36539e6a2f3585ecdb0cf6a4
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.github.com/adah1972/libunibreak/blob/libunibreak_8_0_1/NEWS
---
 pkgs/by-name/li/libunibreak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libunibreak/package.nix b/pkgs/by-name/li/libunibreak/package.nix
index acbde42a6ec8..ed9d02f6b06b 100644
--- a/pkgs/by-name/li/libunibreak/package.nix
+++ b/pkgs/by-name/li/libunibreak/package.nix
@@ -3,8 +3,8 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  version ? "8.0",
-  hash ? "sha256-ssIBl+lLOJsSXSS8lDqUqIcGRPRal0PXtRRK2dqivZQ=",
+  version ? "8.0.1",
+  hash ? "sha256-CjwdIuh2X4dLgSdGrMtnqZPPzOj59We+TI/WJ3bntrY=",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
