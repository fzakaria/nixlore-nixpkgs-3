From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emem: 0.2.20 -> 0.2.22
Date: Sun, 24 Jul 2016 14:03:54 +0000
Message-ID: <17230.patch.68ac9bda916a@nixpkgs.nixlore.dev>
In-Reply-To: <17230@nixpkgs.nixlore.dev>
References: <17230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17230/commits/68ac9bda916ab11de235b40a7ddd908b743d569a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/emem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/emem/default.nix b/pkgs/applications/misc/emem/default.nix
index 7e4f72f8e38c..08bed13ee4c9 100644
--- a/pkgs/applications/misc/emem/default.nix
+++ b/pkgs/applications/misc/emem/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "emem";
-  version = "0.2.20";
+  version = "0.2.22";
   name = "${pname}-${version}";
 
   inherit jdk;
 
   src = fetchurl {
     url = "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
-    sha256 = "05lpgcgznqrcsipv989a7ywr2kld7wbz5jv6d2wvbqs74ryrmn66";
+    sha256 = "0s7w34h18b076hhg327gvn9lrhmy2qknh7qzsywpv9l7j7l8jfv5";
   };
 
   buildInputs = [ ];
