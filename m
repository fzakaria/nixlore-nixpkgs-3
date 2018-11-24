From: "Sophia Gold" <sophiagoldnyc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune/jbuilder 1.5.1
Date: Sat, 24 Nov 2018 21:15:03 +0000
Message-ID: <50997.patch.9131e8ab0a6d@nixpkgs.nixlore.dev>
In-Reply-To: <50997@nixpkgs.nixlore.dev>
References: <50997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50997/commits/9131e8ab0a6de48bf81a67be1c34b545ef656463
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/jbuilder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/jbuilder/default.nix b/pkgs/development/tools/ocaml/jbuilder/default.nix
index c30478132cf2..4aa095463400 100644
--- a/pkgs/development/tools/ocaml/jbuilder/default.nix
+++ b/pkgs/development/tools/ocaml/jbuilder/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "jbuilder-${version}";
-  version = "1.0.1";
+  version = "1.5.1";
   src = fetchFromGitHub {
     owner = "ocaml";
     repo = "dune";
     rev = "${version}";
-    sha256 = "0k6r9qrbwlnb4rqwqys5fr7khwza7n7d8wpgl9jbb3xpag2zl3q9";
+    sha256 = "abc45a0b5c49795d564bf3b201a224a3c416021bde8e4c051dff011ad2db89eb";
   };
 
   buildInputs = with ocamlPackages; [ ocaml findlib ];
