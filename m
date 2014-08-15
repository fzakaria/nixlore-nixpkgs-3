From: "Daniel Bergey" <bergey@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update haskellPackages.imm to 0.6.0.2
Date: Fri, 15 Aug 2014 19:09:54 +0000
Message-ID: <3618.patch.61960858c46c@nixpkgs.nixlore.dev>
In-Reply-To: <3618@nixpkgs.nixlore.dev>
References: <3618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3618/commits/61960858c46cac7275a8d8164cbba3dfa4cd8186
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses latest version of tls; builds without patching
---
 pkgs/development/libraries/haskell/imm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/imm/default.nix b/pkgs/development/libraries/haskell/imm/default.nix
index 24a96ba028a9..5529f27eb5e9 100644
--- a/pkgs/development/libraries/haskell/imm/default.nix
+++ b/pkgs/development/libraries/haskell/imm/default.nix
@@ -9,8 +9,8 @@
 
 cabal.mkDerivation (self: {
   pname = "imm";
-  version = "0.6.0.1";
-  sha256 = "11m6937wafl6nic69mbibrjnxib503907y21n9zmsxc8vnjl3pps";
+  version = "0.6.0.2";
+  sha256 = "0bawp8zqpkxig33ybv0yxv6bh51rfhsyp0q7l0lh61gy17rx0gsa";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
