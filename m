From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pioneers: 0.12.3 -> 15.4
Date: Wed, 28 Feb 2018 03:06:53 +0000
Message-ID: <35967.patch.40ae1a571158@nixpkgs.nixlore.dev>
In-Reply-To: <35967@nixpkgs.nixlore.dev>
References: <35967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35967/commits/40ae1a5711587cf6a3fa41e62e26bd1b6f6305d8
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneersai -h` got 0 exit code
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneersai --help` got 0 exit code
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneersai help` got 0 exit code
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneersai --version` and found version 15.4
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneers-server-console -h` got 0 exit code
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneers-server-console --help` got 0 exit code
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneers-server-console --version` and found version 15.4
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneers-metaserver -h` got 0 exit code
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneers-metaserver --help` got 0 exit code
- ran `/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneers-metaserver --version` and found version 15.4
- found 15.4 with grep in /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4
- found 15.4 in filename of file in /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4

cc "@viric"
---
 pkgs/games/pioneers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/pioneers/default.nix b/pkgs/games/pioneers/default.nix
index 3898ddba7139..95bcc3313cc4 100644
--- a/pkgs/games/pioneers/default.nix
+++ b/pkgs/games/pioneers/default.nix
@@ -1,10 +1,10 @@
 {stdenv, fetchurl, gtk2, pkgconfig, intltool } :
 
 stdenv.mkDerivation rec {
-  name = "pioneers-0.12.3";
+  name = "pioneers-15.4";
   src = fetchurl {
     url = "mirror://sourceforge/pio/${name}.tar.gz";
-    sha256 = "1yqypk5wmia8fqyrg9mn9xw6yfd0fpkxj1355csw1hgx8mh44y1d";
+    sha256 = "1p1d18hrfmqcnghip3shkzcs5qkz6j99jvkdkqfi7pqdvjc323cs";
   };
 
   nativeBuildInputs = [ pkgconfig ];
