From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/88] vue-language-server: 3.4.3 -> 3.4.4
Date: Sun, 04 Oct 2026 18:43:57 +0000
Message-ID: <570239.patch.18ff3c50b0b3@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/18ff3c50b0b3fa09e89b5fb02505afa3143c918c
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vue-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index bfb2e3778718..143cb35389ab 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vue-language-server";
-  version = "3.4.3";
+  version = "3.4.4";
 
   src = fetchFromGitHub {
     owner = "vuejs";
     repo = "language-tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Tg090DbtSwQtgpMdI8zeeLZSWy9lVuLp8X4Hs0qs+WU=";
+    hash = "sha256-6B85Z10sqq7cdFg3WObweolqvWD9WRx9sI92tGXKJ/I=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-53ZjsMHpBgpDYPNYI7bM/AdLaOKGoZym8AZXOEbMsfI=";
+    hash = "sha256-Yvgu0VuZLx5jgG6DgFwPMmki2MjlWHTS5I+XFkiceVM=";
   };
 
   nativeBuildInputs = [
