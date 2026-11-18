From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shader-slang: 2026.21 -> 2026.24.2
Date: Wed, 18 Nov 2026 20:07:54 +0000
Message-ID: <590056.patch.5aa66cb21bb0@nixpkgs.nixlore.dev>
In-Reply-To: <590056@nixpkgs.nixlore.dev>
References: <590056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590056/commits/5aa66cb21bb0f64909e9d2c3ca8e20492c28a2de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index c07afb08f182..219d6aa9dc89 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2026.21";
+  version = "2026.24.2";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JSRxVdo7Xp06GmoLtCKN6IwyskCPrgbp4OFoqyt/gEk=";
+    hash = "sha256-0VXrU9qdDF8ot7FNdj78XpPjkO1mUrpiazP3TGU+7I4=";
     fetchSubmodules = true;
   };
 
