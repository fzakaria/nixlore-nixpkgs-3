From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_024/100]_ocamlPackages.lame:_0.3.7_=E2=86=92_0.3.8?=
Date: Fri, 01 Jan 2027 09:52:19 +0000
Message-ID: <610097.patch.21273fec1bdd@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/21273fec1bddfb0e06106684050149fe9875b66f
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f4eed2e6d15408ac041a3865fdd1c3d4e075100c)
---
 pkgs/development/ocaml-modules/lame/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lame/default.nix b/pkgs/development/ocaml-modules/lame/default.nix
index 5070cfd9c39d..79a0b196059d 100644
--- a/pkgs/development/ocaml-modules/lame/default.nix
+++ b/pkgs/development/ocaml-modules/lame/default.nix
@@ -9,15 +9,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "lame";
-  version = "0.3.7";
-
-  minimalOCamlVersion = "4.06";
+  version = "0.3.8";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-lame";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ZzoGFQQrBf17TaBPSFDQ1yHaQnva56YLmscOacrKBI=";
+    hash = "sha256-B+eTpr/OtY64xXkxrWEkVLoEZfQ5QT/DvxcJxIhqrdU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
