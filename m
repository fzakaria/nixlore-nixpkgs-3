From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emem: 0.2.29 -> 0.2.30
Date: Mon, 06 Mar 2017 15:11:02 +0000
Message-ID: <23558.patch.c77c6419aabc@nixpkgs.nixlore.dev>
In-Reply-To: <23558@nixpkgs.nixlore.dev>
References: <23558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23558/commits/c77c6419aabc7e09748bc521855521b11d995b04
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/emem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/emem/default.nix b/pkgs/applications/misc/emem/default.nix
index 77549ce4df40..dece483fd214 100644
--- a/pkgs/applications/misc/emem/default.nix
+++ b/pkgs/applications/misc/emem/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "emem";
-  version = "0.2.29";
+  version = "0.2.30";
   name = "${pname}-${version}";
 
   inherit jdk;
 
   src = fetchurl {
     url = "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
-    sha256 = "1282m4qwdn6phg5x71l470vs1kld8lfhv5k8yvhp9i7frm29b6w7";
+    sha256 = "1gvryia2s1hzkkanw1ljy59yc30z3x29x3qhwb44zkl5lqi7813l";
   };
 
   buildInputs = [ ];
