From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vue-language-server: 3.3.14 -> 3.4.3
Date: Tue, 08 Dec 2026 05:39:49 +0000
Message-ID: <599072.patch.c71faf6f9b57@nixpkgs.nixlore.dev>
In-Reply-To: <599072@nixpkgs.nixlore.dev>
References: <599072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599072/commits/c71faf6f9b579d418ba5e8ee51ebdce3b371495f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vue-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index cc1ec17a3f1c..bfb2e3778718 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vue-language-server";
-  version = "3.3.14";
+  version = "3.4.3";
 
   src = fetchFromGitHub {
     owner = "vuejs";
     repo = "language-tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6u1zxgPJQcUJXn+i+iIvVy3xMwARu1sregrWqFu6gKo=";
+    hash = "sha256-Tg090DbtSwQtgpMdI8zeeLZSWy9lVuLp8X4Hs0qs+WU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-ySBaiUj++HqMRQM5b2LSLkwnzDbnxplmg/Lq1dKQqGY=";
+    hash = "sha256-53ZjsMHpBgpDYPNYI7bM/AdLaOKGoZym8AZXOEbMsfI=";
   };
 
   nativeBuildInputs = [
