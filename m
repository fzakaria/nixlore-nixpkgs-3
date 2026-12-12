From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.charon: 2026.12.06 -> 2026.12.23
Date: Sat, 12 Dec 2026 15:54:14 +0000
Message-ID: <601407.patch.8616b67b4590@nixpkgs.nixlore.dev>
In-Reply-To: <601407@nixpkgs.nixlore.dev>
References: <601407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601407/commits/8616b67b45903007c773a7719546730c55019c28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212155414.1Zd1sEWNGBjfcOlX9YkRCT2lCNSZK3Let2BpyH1quJw@z>

---
 pkgs/development/ocaml-modules/charon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/charon/default.nix b/pkgs/development/ocaml-modules/charon/default.nix
index 280fa3be7395..a07b0c664a37 100644
--- a/pkgs/development/ocaml-modules/charon/default.nix
+++ b/pkgs/development/ocaml-modules/charon/default.nix
@@ -19,7 +19,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "charon";
-  version = "2026.12.06";
+  version = "2026.12.23";
   __structuredAttrs = true;
 
   minimalOCamlVersion = "5.3";
@@ -28,7 +28,7 @@ buildDunePackage (finalAttrs: {
     owner = "AeneasVerif";
     repo = "charon";
     tag = "nightly-${finalAttrs.version}";
-    hash = "sha256-5UTpmGmFgsDZyP0LtpBZfgGsGHpuprT27xPMeS3v/xE=";
+    hash = "sha256-DZ3FmVZruiAdssEzOPh/dydXUKD+uCQxWXZjatIyBKA=";
   };
 
   propagatedBuildInputs = [
