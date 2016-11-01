From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladspaPlugins-git: 2015-03-04 -> 2016-08-17
Date: Tue, 01 Nov 2016 13:45:54 +0000
Message-ID: <20055.patch.39ffed2907da@nixpkgs.nixlore.dev>
In-Reply-To: <20055@nixpkgs.nixlore.dev>
References: <20055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20055/commits/39ffed2907da06118ccdb4cb16b49035a4c2c46c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ladspa-plugins/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/ladspa-plugins/git.nix b/pkgs/applications/audio/ladspa-plugins/git.nix
index ef34eb91600a..dc920e7155f4 100644
--- a/pkgs/applications/audio/ladspa-plugins/git.nix
+++ b/pkgs/applications/audio/ladspa-plugins/git.nix
@@ -2,12 +2,12 @@
 , perl, perlPackages }:
 
 stdenv.mkDerivation {
-  name = "swh-plugins-git-2015-03-04";
+  name = "swh-plugins-git-2016-08-17";
 
   src = fetchgit {
     url = https://github.com/swh/ladspa.git;
-    rev = "4b8437e8037cace3d5bf8ce6d1d1da0182aba686";
-    sha256 = "1rmqm4780dhp0pj2scl3k7m8hpp1x6w6ln4wwg954zb9570rqaxx";
+    rev = "8b50f3434b8b30dff16020d17608ced9ee04477b";
+    sha256 = "1c98z2xxz9pgcb4dg99gz8qrylh5cnag0j18a52d88ifsy24isvq";
   };
 
   buildInputs = [ autoreconfHook fftw ladspaH libxml2 pkgconfig perl perlPackages.XMLParser ];
