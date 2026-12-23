From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_getdata:_0.12.0_=E2=86=92_0.12.1?=
Date: Wed, 23 Dec 2026 05:02:51 +0000
Message-ID: <606274.patch.7b32fbb41e67@nixpkgs.nixlore.dev>
In-Reply-To: <606274@nixpkgs.nixlore.dev>
References: <606274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606274/commits/7b32fbb41e67ff3b6a0c2e4ed18ec5c4ec0429e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getdata/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/getdata/package.nix b/pkgs/by-name/ge/getdata/package.nix
index d7cdea60e21a..cb1c563e4bcb 100644
--- a/pkgs/by-name/ge/getdata/package.nix
+++ b/pkgs/by-name/ge/getdata/package.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "getdata";
-  version = "0.12.0";
+  version = "0.12.1";
   src = fetchFromGitHub {
     owner = "ketiltrout";
     repo = "getdata";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WwWUfzeTZaW+PDLHIjZia0eXg9zrxqM5O0GYWNX6zMY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q2IgpRaGcY7HbIsKQrH649BdcYZN3tsCjWhOXleBniA=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
