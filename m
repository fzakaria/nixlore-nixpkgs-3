From: "Marius Bergmann" <marius@yeai.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepalived: 1.3.2 -> 1.3.4
Date: Sun, 19 Feb 2017 18:26:30 +0000
Message-ID: <22999.patch.f40edcc9989c@nixpkgs.nixlore.dev>
In-Reply-To: <22999@nixpkgs.nixlore.dev>
References: <22999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22999/commits/f40edcc9989c86927ab9166d9f6c8982f15ac12f
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/keepalived/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/keepalived/default.nix b/pkgs/tools/networking/keepalived/default.nix
index 1f5a6216e7b5..6e18e1dba1dd 100644
--- a/pkgs/tools/networking/keepalived/default.nix
+++ b/pkgs/tools/networking/keepalived/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "keepalived-${version}";
-  version = "1.3.2";
+  version = "1.3.4";
 
   src = fetchFromGitHub {
     owner = "acassen";
     repo = "keepalived";
     rev = "v${version}";
-    sha256 = "1mfw8116b7j8y37l382v154yssm635kbm72f4x8303g5zwg6n6qx";
+    sha256 = "0vmflvr7j53dhpfawd1l2kkqw9prs2vl6r4a8rv5ilrrj3j0q989";
   };
 
   buildInputs = [
