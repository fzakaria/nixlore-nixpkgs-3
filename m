From: "Eleina Mironia" <ellie@eleina.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] base16-schemes: 0-unstable-2026-01-15 -> 0-unstable-2026-11-30
Date: Tue, 29 Dec 2026 22:33:14 +0000
Message-ID: <609179.patch.f8e7646d20e2@nixpkgs.nixlore.dev>
In-Reply-To: <609179@nixpkgs.nixlore.dev>
References: <609179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609179/commits/f8e7646d20e28cba219de4523fb9a5001a9f3a44
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base16-schemes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/base16-schemes/package.nix b/pkgs/by-name/ba/base16-schemes/package.nix
index 40e41babd10c..5c4bddfc5c40 100644
--- a/pkgs/by-name/ba/base16-schemes/package.nix
+++ b/pkgs/by-name/ba/base16-schemes/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "base16-schemes";
-  version = "0-unstable-2026-01-15";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "tinted-theming";
     repo = "schemes";
-    rev = "43dd14f6466a782bd57419fdfb5f398c74d6ac53";
-    hash = "sha256-AWTIYZ1tZab0YwAQwgt5yO4ucqZoc4iXX002Byy7pRY=";
+    rev = "6f92e2d42f1ecff784a7a7b2e1dc9da00a97b8b6";
+    hash = "sha256-aN2/dKjE+lLJN/2z+igmUU17+df9ayfnqeqQqQsw80E=";
   };
 
   installPhase = ''
