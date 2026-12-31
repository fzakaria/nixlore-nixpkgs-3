From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vue-language-server: 3.4.4 -> 3.4.5
Date: Thu, 31 Dec 2026 07:00:05 +0000
Message-ID: <609726.patch.ccd3857a0bf4@nixpkgs.nixlore.dev>
In-Reply-To: <609726@nixpkgs.nixlore.dev>
References: <609726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609726/commits/ccd3857a0bf42fb90ace3eddc904ec17a9f11195
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vue-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index 037e8451578a..3ea9ca4bf6ae 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vue-language-server";
-  version = "3.4.4";
+  version = "3.4.5";
 
   src = fetchFromGitHub {
     owner = "vuejs";
     repo = "language-tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6B85Z10sqq7cdFg3WObweolqvWD9WRx9sI92tGXKJ/I=";
+    hash = "sha256-CPnSrGyVzDk6dnvEUPrySQ5ljGDfd/YUDBX+oI+Parw=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-Yvgu0VuZLx5jgG6DgFwPMmki2MjlWHTS5I+XFkiceVM=";
+    hash = "sha256-TKBvyfueEgFtaXRbPB5cVNCZRzPR15m9BcoJn+bn8i4=";
   };
 
   nativeBuildInputs = [
