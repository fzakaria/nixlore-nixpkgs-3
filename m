From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traceroute: 2.0.20 -> 2.0.21
Date: Sat, 24 Jan 2015 16:06:25 +0000
Message-ID: <5934.patch.a4fcdc0ce953@nixpkgs.nixlore.dev>
In-Reply-To: <5934@nixpkgs.nixlore.dev>
References: <5934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5934/commits/a4fcdc0ce95395da6769ac8da5ff2df844148ceb
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/traceroute/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/traceroute/default.nix b/pkgs/tools/networking/traceroute/default.nix
index 0762254b706f..2ce8d1cde3eb 100644
--- a/pkgs/tools/networking/traceroute/default.nix
+++ b/pkgs/tools/networking/traceroute/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "traceroute-${version}";
-  version = "2.0.20";
+  version = "2.0.21";
 
   src = fetchurl {
     url = "http://downloads.sourceforge.net/traceroute/${name}.tar.gz";
-    sha256 = "0wf2xnh5hm81fdn6dbkqqqlwbn6gdvy178zkpzbjhm694navmb1g";
+    sha256 = "1q4n9s42nfcc4fmnwmrsiabvqrcaagiagmmqj9r5hfmi63pr7b7p";
   };
 
   makeFlags = "prefix=$(out)";
