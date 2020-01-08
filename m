From: "Greg Pevnev" <grigory.pevnev@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reattach-to-user-namespace: 2.7 -> 2.8
Date: Wed, 08 Jan 2020 10:57:26 +0000
Message-ID: <77306.patch.a17dbd86ad10@nixpkgs.nixlore.dev>
In-Reply-To: <77306@nixpkgs.nixlore.dev>
References: <77306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77306/commits/a17dbd86ad10181eff309beb6b471b4bc54e0815
X-GitHub-Login: gpevnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add macOS Catalina (10.15) "support".
---
 .../os-specific/darwin/reattach-to-user-namespace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix b/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix
index d4f20ede2efa..768ca6cf9c97 100644
--- a/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix
+++ b/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "reattach-to-user-namespace";
-  version = "2.7";
+  version = "2.8";
 
   src = fetchurl {
     url = "https://github.com/ChrisJohnsen/tmux-MacOSX-pasteboard/archive/v${version}.tar.gz";
-    sha256 = "00mjyj8yicrpnlm46rlbkvxgl5381l8xawh7rmjk10p3zrm56jbv";
+    sha256 = "0xxxdd26rcplhpvi2vy6crxadk3d1qkq4xry10lwq6dyya2jf6wb";
   };
 
   buildFlags = [ "ARCHES=x86_64" ];
