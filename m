From: "Alexei Boronine" <alexei@boronine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP
Date: Sat, 23 Mar 2019 02:36:04 +0000
Message-ID: <58158.patch.35012794bc25@nixpkgs.nixlore.dev>
In-Reply-To: <58158@nixpkgs.nixlore.dev>
References: <58158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58158/commits/35012794bc255a83e3e764751d909a302ca5b495
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 505401975e2f..d4f86dd02180 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -49,6 +49,7 @@ let
   */
   makeFullPerlPath = deps: makePerlPath (stdenv.lib.misc.closePropagation deps);
 
+
   ack = buildPerlPackage rec {
     name = "ack-2.24";
     src = fetchurl {
