From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxsuite: 0.8.2 -> 0.8.4
Date: Mon, 14 Dec 2026 23:35:04 +0000
Message-ID: <602566.patch.2a58c808ef31@nixpkgs.nixlore.dev>
In-Reply-To: <602566@nixpkgs.nixlore.dev>
References: <602566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602566/commits/2a58c808ef316e03276c201536474a20752a38cc
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simple-robotics/proxsuite/compare/v0.8.2...v0.8.4

Changelog: https://github.com/Simple-Robotics/proxsuite/blob/v0.8.4/CHANGELOG.md
---
 pkgs/by-name/pr/proxsuite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix
index 2d56b5042957..694c05b9e928 100644
--- a/pkgs/by-name/pr/proxsuite/package.nix
+++ b/pkgs/by-name/pr/proxsuite/package.nix
@@ -26,13 +26,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxsuite";
-  version = "0.8.2";
+  version = "0.8.4";
 
   src = fetchFromGitHub {
     owner = "simple-robotics";
     repo = "proxsuite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zAYQJeUuLwNwyoV2QCpKp7YzJv7hLTwUQwMCWHYI5vo=";
+    hash = "sha256-3Pfu73QhnaTRsSATg7sa4YqRGxfTU8UsgL/KZQ/yQH8=";
   };
 
   outputs = [
