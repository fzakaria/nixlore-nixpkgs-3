From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] altcoins: remove haskellPackages from input arguments
Date: Thu, 15 Nov 2018 02:42:01 +0000
Message-ID: <50382.patch.8fdb7dbb5a75@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382/commits/8fdb7dbb5a757f83235c67b41b41d340ec42100a
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be used

Signed-off-by: William Casarin <jb55@jb55.com>
---
 pkgs/applications/altcoins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 87945988321b..15c768597eb2 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -1,4 +1,4 @@
-{ callPackage, boost155, boost165, openssl_1_1, haskellPackages, darwin, libsForQt5, miniupnpc_2, python3, buildGo110Package }:
+{ callPackage, boost155, boost165, openssl_1_1, darwin, libsForQt5, miniupnpc_2, python3, buildGo110Package }:
 
 rec {
 
