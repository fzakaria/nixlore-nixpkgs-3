From: "Tmplt" <tmplt@dragons.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xst: repo owner neeasade -> gnotclub
Date: Mon, 22 Jul 2019 10:27:13 +0000
Message-ID: <65257.patch.bb1a648506b9@nixpkgs.nixlore.dev>
In-Reply-To: <65257@nixpkgs.nixlore.dev>
References: <65257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65257/commits/bb1a648506b9b8bfdabeb48abe446bfe9eafaccb
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neeasade/xst forwards to gnotclub/xst.
---
 pkgs/applications/misc/st/xst.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/st/xst.nix b/pkgs/applications/misc/st/xst.nix
index b63a41bb9156..1a9e3f4ecc11 100644
--- a/pkgs/applications/misc/st/xst.nix
+++ b/pkgs/applications/misc/st/xst.nix
@@ -9,7 +9,7 @@ in stdenv.mkDerivation {
   inherit name;
 
   src = fetchFromGitHub {
-    owner = "neeasade";
+    owner = "gnotclub";
     repo = "xst";
     rev = "v${version}";
     sha256 = "1fh4y2w0icaij99kihl3w8j5d5b38d72afp17c81pi57f43ss6pc";
