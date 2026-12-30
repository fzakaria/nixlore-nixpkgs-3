From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.posix-base: 4.0.2 -> 4.1.0
Date: Wed, 30 Dec 2026 22:31:37 +0000
Message-ID: <609592.patch.880bff30c49a@nixpkgs.nixlore.dev>
In-Reply-To: <609592@nixpkgs.nixlore.dev>
References: <609592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609592/commits/880bff30c49a5ce4b6519b3fc4ae4a0ffaf5b7e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/posix/base.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/posix/base.nix b/pkgs/development/ocaml-modules/posix/base.nix
index 2b36a96f08f8..1198f4f4609a 100644
--- a/pkgs/development/ocaml-modules/posix/base.nix
+++ b/pkgs/development/ocaml-modules/posix/base.nix
@@ -8,13 +8,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "posix-base";
-  version = "4.0.2";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-posix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nBSIuz4WEnESlECdKujEcSxFOcSBFxW1zo7J/lT/lCY=";
+    hash = "sha256-07j7qTTxhWQQ7UxNmvG4ugtu+U3UQChAE/yM1sGqyAw=";
   };
 
   propagatedBuildInputs = [
