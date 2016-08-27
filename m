From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source-code-pro: 2.010 -> 2.030
Date: Sat, 27 Aug 2016 08:48:35 +0000
Message-ID: <18033.patch.6879f1e57ee8@nixpkgs.nixlore.dev>
In-Reply-To: <18033@nixpkgs.nixlore.dev>
References: <18033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18033/commits/6879f1e57ee83415ad19e76950f9d7f171945fc4
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/source-code-pro/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/source-code-pro/default.nix b/pkgs/data/fonts/source-code-pro/default.nix
index aac66188cca7..f5d065fd9c4a 100644
--- a/pkgs/data/fonts/source-code-pro/default.nix
+++ b/pkgs/data/fonts/source-code-pro/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   name = "source-code-pro-${version}";
-  version = "2.010";
+  version = "2.030";
 
   src = fetchFromGitHub {
     owner = "adobe-fonts";
     repo = "source-code-pro";
-    rev = "2.010R-ro/1.030R-it";
-    name = "2.010R-ro-1.030R-it";
-    sha256 = "0f40g23lfcajpd5m9r1z7v8x011dsfs6ba7fihjal6yzaf5hb6mh";
+    rev = "2.030R-ro/1.050R-it";
+    name = "2.030R-ro-1.050R-it";
+    sha256 = "0hc5kflr8xzqgdm0c3gbgb1paygznxmnivkylid69ipc7wnicx1n";
   };
 
   phases = "unpackPhase installPhase";
