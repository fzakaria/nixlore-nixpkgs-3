From: "Aleksey Zhukov" <drdaeman@drdaeman.pp.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pycharm-community: 2017.1 -> 2017.1.2
Date: Wed, 10 May 2017 12:53:52 +0000
Message-ID: <25673.patch.3f61b9bc241a@nixpkgs.nixlore.dev>
In-Reply-To: <25673@nixpkgs.nixlore.dev>
References: <25673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25673/commits/3f61b9bc241a00d545ef6fb1d47bbec96d7a8ece
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index cffb44730c64..3d594af35e64 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -305,12 +305,12 @@ in
 
   pycharm-community = buildPycharm rec {
     name = "pycharm-community-${version}";
-    version = "2017.1";
+    version = "2017.1.2";
     description = "PyCharm Community Edition";
     license = stdenv.lib.licenses.asl20;
     src = fetchurl {
       url = "https://download.jetbrains.com/python/${name}.tar.gz";
-      sha256 = "14p6f15n0927awgpsdsdqgmdfbbwkykrw5xggz5hnfl7d05i4sb6";
+      sha256 = "03c352lj6vnc7cs5ch8p12i4f95qadnibzbrxmxv5xqglpdrp7g9";
     };
     wmClass = "jetbrains-pycharm-ce";
   };
