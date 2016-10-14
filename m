From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faba-icon-theme: 2016-06-02 -> 2016-09-13
Date: Fri, 14 Oct 2016 10:12:12 +0000
Message-ID: <19546.patch.ebcd7f2a6396@nixpkgs.nixlore.dev>
In-Reply-To: <19546@nixpkgs.nixlore.dev>
References: <19546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19546/commits/ebcd7f2a63961da0e988e5dab95353d75a4345a9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/faba-icon-theme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/icons/faba-icon-theme/default.nix b/pkgs/data/icons/faba-icon-theme/default.nix
index b83abbe7e80c..37f46060ae31 100644
--- a/pkgs/data/icons/faba-icon-theme/default.nix
+++ b/pkgs/data/icons/faba-icon-theme/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   name = "${package-name}-${version}";
   package-name = "faba-icon-theme";
-  version = "2016-06-02";
+  version = "2016-09-13";
 
   src = fetchFromGitHub {
     owner = "moka-project";
     repo = package-name;
-    rev = "e50649d0171fd8cce42404c7c5002d77710ffcfc";
-    sha256 = "1fn969a6l58asnl9181c2z1fsj4dybl2mgbcpwig20bri6q7yz20";
+    rev = "00431894bce5fb1b8caccaee064788996be228a7";
+    sha256 = "0hif030pd4w3s851k0s65w0mf2pik10ha25ycpsv91gpbgarqcns";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
