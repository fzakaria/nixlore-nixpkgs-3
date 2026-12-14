From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gecode:_6.6.2_=E2=86=92_6.6.3?=
Date: Mon, 14 Dec 2026 10:12:59 +0000
Message-ID: <602263.patch.4f9c22624451@nixpkgs.nixlore.dev>
In-Reply-To: <602263@nixpkgs.nixlore.dev>
References: <602263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602263/commits/4f9c22624451e52cad2d1312c47ef1d94eebc65d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gecode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gecode/package.nix b/pkgs/by-name/ge/gecode/package.nix
index 51d781091916..7258b95a6824 100644
--- a/pkgs/by-name/ge/gecode/package.nix
+++ b/pkgs/by-name/ge/gecode/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gecode";
-  version = "6.6.2";
+  version = "6.6.3";
 
   src = fetchFromGitHub {
     owner = "Gecode";
     repo = "gecode";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-SQ8wB5uiLCC9KSktVsJrc12DzHjEChj1fMoeIbe+n9w=";
+    hash = "sha256-CRzVQOsGcI7u4+9oHxwvaXJbvf6dlMWcfl+vNUxiCrk=";
   };
 
   enableParallelBuilding = true;
