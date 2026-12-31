From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webdav: 6.0.2 -> 6.0.3
Date: Thu, 31 Dec 2026 15:25:26 +0000
Message-ID: <609867.patch.0775d77f84e4@nixpkgs.nixlore.dev>
In-Reply-To: <609867@nixpkgs.nixlore.dev>
References: <609867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609867/commits/0775d77f84e442d431a1e67c4462850cb96a82fe
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacdias/webdav/compare/v6.0.2...v6.0.3

Changelog: https://github.com/hacdias/webdav/releases/tag/v6.0.3
---
 pkgs/by-name/we/webdav/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index bc02960f5fa4..86718187c035 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "webdav";
-  version = "6.0.2";
+  version = "6.0.3";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qR3H2LF9Y23bGXALcBj9J/elP+4HcMvVyjYIS8bQPdQ=";
+    hash = "sha256-vx/GhwZEso3J9iBuXVrh69/3No3uw+xC6zsgO0VkiY8=";
   };
 
   vendorHash = "sha256-ZWJFuTZSBvg5rHp2K/GyDU7vTuw1cCyJpsVs+VAnseY=";
