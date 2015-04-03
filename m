From: "Calvin Beck" <hobbes@ualberta.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed hashes for cabal2nix.
Date: Fri, 03 Apr 2015 04:52:45 +0000
Message-ID: <7142.patch.bc5912f93cd1@nixpkgs.nixlore.dev>
In-Reply-To: <7142@nixpkgs.nixlore.dev>
References: <7142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7142/commits/bc5912f93cd112058e187fd12046e7910dc9da3f
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6ad5310d1e1b..09d850f55260 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -723,8 +723,8 @@ self: super: {
     version = "20150318";
     src = pkgs.fetchgit {
       url = "http://github.com/NixOS/cabal2nix.git";
-      rev = "d131b2b2db1bc37a10bbc40c3adea3f006633a5e";
-      sha256 = "0s92mdkgjqkqby6b1lrxs5dh9ja49sj5jpdc56g5v8g03h3g9m0a";
+      rev = "33c83599330d67929bef9b3bf10131e352bd108c";
+      sha256 = "18bq66n67bx8x2bqmw5yn7nq5dzzp37c19n5w89p90a07jpxxka3";
       deepClone = true;
     };
     isLibrary = false;
