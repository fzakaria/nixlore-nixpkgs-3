From: "Henry Till" <henrytill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: 6.1.1 -> 6.2
Date: Mon, 22 Jun 2015 23:30:35 +0000
Message-ID: <8467.patch.e6e04d3a455d@nixpkgs.nixlore.dev>
In-Reply-To: <8467@nixpkgs.nixlore.dev>
References: <8467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8467/commits/e6e04d3a455d6f3a33b5dad444e7d1a6be6d96e7
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index e0181c6ed584..1affd1fa5827 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -31,11 +31,11 @@ in
 
 stdenv.mkDerivation rec {
   name = "racket-${version}";
-  version = "6.1.1";
+  version = "6.2";
 
   src = fetchurl {
     url = "http://mirror.racket-lang.org/installers/${version}/${name}-src.tgz";
-    sha256 = "090269522d20e7a5ce85d2251a126745746ebf5e87554c05efe03f3b7173da75";
+    sha256 = "05g60fzb9dzf52xj9n7s4prybwbr8dqjq94mbdmw5cxk88vi2c8k";
   };
 
   FONTCONFIG_FILE = fontsConf;
