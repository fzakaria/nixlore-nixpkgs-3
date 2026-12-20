From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnxml: 0.18.5 -> 0.18.6
Date: Sun, 20 Dec 2026 16:07:36 +0000
Message-ID: <605107.patch.4d5e6684f85f@nixpkgs.nixlore.dev>
In-Reply-To: <605107@nixpkgs.nixlore.dev>
References: <605107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605107/commits/4d5e6684f85fcc702c4857b2d7cc73e2d5265df2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b56747394ddea41f3f627005c60c3bd989a3d71b)
---
 pkgs/by-name/li/libnxml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnxml/package.nix b/pkgs/by-name/li/libnxml/package.nix
index abfa3959d5cb..1983e4e74946 100644
--- a/pkgs/by-name/li/libnxml/package.nix
+++ b/pkgs/by-name/li/libnxml/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnxml";
-  version = "0.18.5";
+  version = "0.18.6";
 
   src = fetchFromGitHub {
     owner = "bakulf";
     repo = "libnxml";
     tag = finalAttrs.version;
-    hash = "sha256-6KI1bsfDgGJ4x8Wv7fcwCKm5AILa3jLnV53JY1g9B+M=";
+    hash = "sha256-PbTTnCS4QnBBVmdri3cIxYl0CVdXM7hImA14P6r5a1k=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
