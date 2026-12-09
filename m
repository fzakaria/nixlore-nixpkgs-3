From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunxi-tools: 0-unstable-2026-11-24 -> 0-unstable-2026-12-19
Date: Wed, 09 Dec 2026 16:01:18 +0000
Message-ID: <599896.patch.4c6dce2b73b0@nixpkgs.nixlore.dev>
In-Reply-To: <599896@nixpkgs.nixlore.dev>
References: <599896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599896/commits/4c6dce2b73b000937c86892a93e441daea702eb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunxi-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index d0293a762f41..17bcdd9a2722 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "sunxi-tools";
-  version = "0-unstable-2026-11-24";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "linux-sunxi";
     repo = "sunxi-tools";
-    rev = "0237931bb3d66de17c441a3c94d0e4b39e1308d1";
-    sha256 = "sha256-RDjdoJD5qkYK0DAURiwGcUQL0jKheAJfUwTKkpO9fgM=";
+    rev = "2549daa189bb3559470a667bddfa6e3afbc428bc";
+    sha256 = "sha256-M43a5IVY/meckK+VURpJ7NrC3tgLsSNtP3up79phTgA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
