From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@sourcediver.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: 4.5.10 -> 4.5.13
Date: Fri, 01 Sep 2017 19:32:36 +0000
Message-ID: <28865.patch.cc4876e33c5a@nixpkgs.nixlore.dev>
In-Reply-To: <28865@nixpkgs.nixlore.dev>
References: <28865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28865/commits/cc4876e33c5aacb8a39cfa47b5b56bdfda8a6106
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 85f80ffcd055..3314a46a95fc 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -19,11 +19,11 @@ with lib;
 
 stdenv.mkDerivation rec {
   name = "samba-${version}";
-  version = "4.5.10";
+  version = "4.5.13";
 
   src = fetchurl {
     url = "mirror://samba/pub/samba/stable/${name}.tar.gz";
-    sha256 = "053p8wc6l31rrdn91d04ndn8fz7vrbd4f7sc1ps7wlnmyvsm7dvw";
+    sha256 = "0kfhhjz8v4d1bixz7wnsxgr21dwc6xvhzhb703xrnijr48npdi2z";
   };
 
   outputs = [ "out" "dev" "man" ];
