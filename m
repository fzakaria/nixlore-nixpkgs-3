From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gscan2pdf: 2.3.0 -> 2.5.3
Date: Thu, 30 May 2019 04:30:11 +0000
Message-ID: <62239.patch.a6105f2c406a@nixpkgs.nixlore.dev>
In-Reply-To: <62239@nixpkgs.nixlore.dev>
References: <62239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62239/commits/a6105f2c406a2c9fe42fef8443403adc52305c98
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mail.gnome.org/archives/gnome-announce-list/2019-May/msg00008.html
---
 pkgs/applications/graphics/gscan2pdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
index 9ec82ea2a94b..7ca98d39869e 100644
--- a/pkgs/applications/graphics/gscan2pdf/default.nix
+++ b/pkgs/applications/graphics/gscan2pdf/default.nix
@@ -7,11 +7,11 @@ with stdenv.lib;
 
 perlPackages.buildPerlPackage rec {
   name = "gscan2pdf-${version}";
-  version = "2.3.0";
+  version = "2.5.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/gscan2pdf/${version}/${name}.tar.xz";
-    sha256 = "0mcsmly0j9pmyzh6py8r6sfa30hc6gv300hqq3dxj4hv653vhkk9";
+    sha256 = "0jzl173gffwj40g8vn9v6nr91xiliknzlfyasw4aij2wi588hpyw";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
