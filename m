From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] Add some more stuff to the small channel
Date: Sat, 13 Sep 2014 16:03:20 +0000
Message-ID: <4065.patch.5614b000ed50@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065/commits/5614b000ed50043f9347656cc03eab3da9cb80af
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cf528174465c195dc9807075ef889d91994f018)
---
 nixos/release-small.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index cd3f70287a3a..243dddcd12cf 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -55,7 +55,13 @@ in rec {
     inherit (nixpkgs')
       apacheHttpd_2_2
       apacheHttpd_2_4
+      cmake
+      cryptsetup
       emacs
+      gettext
+      git
+      imagemagick
+      linux
       mysql51
       mysql55
       nginx
@@ -66,6 +72,7 @@ in rec {
       python
       rsyslog
       stdenv
+      subversion
       tarball
       vim;
   };
