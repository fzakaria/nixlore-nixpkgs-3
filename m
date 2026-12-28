From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-gpu-tools: 2.6 -> 2.7
Date: Mon, 28 Dec 2026 13:13:01 +0000
Message-ID: <608475.patch.d22fb158ca38@nixpkgs.nixlore.dev>
In-Reply-To: <608475@nixpkgs.nixlore.dev>
References: <608475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608475/commits/d22fb158ca38f0d7006018b585f6cd2f8d1ee945
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-gpu-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-gpu-tools/package.nix b/pkgs/by-name/in/intel-gpu-tools/package.nix
index b4deedbf45d4..cb2ab9750fca 100644
--- a/pkgs/by-name/in/intel-gpu-tools/package.nix
+++ b/pkgs/by-name/in/intel-gpu-tools/package.nix
@@ -45,14 +45,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-gpu-tools";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "drm";
     repo = "igt-gpu-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bm6CF8XsonQaWgNK+dN2hHJQ+xug7IM1SmQHybkizGQ=";
+    hash = "sha256-+pFBLDaP5mLTA6TOj6Qry5O/0J3qIMlWsFt+11HtfNU=";
   };
 
   nativeBuildInputs = [
