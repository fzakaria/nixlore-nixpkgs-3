From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-settings-daemon: 6.8.4 -> 6.8.5
Date: Thu, 17 Dec 2026 02:21:46 +0000
Message-ID: <603485.patch.f16289c911aa@nixpkgs.nixlore.dev>
In-Reply-To: <603485@nixpkgs.nixlore.dev>
References: <603485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603485/commits/f16289c911aafaae629c25c88a5dae7684d7f3b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-settings-daemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
index 76ab126b5bb4..d1f56a05ec5f 100644
--- a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
+++ b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-settings-daemon";
-  version = "6.8.4";
+  version = "6.8.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-settings-daemon";
     tag = finalAttrs.version;
-    hash = "sha256-u5kP5sPhLdsblc/fAwNHMHLjCBE2xxQCkCT6wNx2npA=";
+    hash = "sha256-pYAWigtDTbpcnR3wmnV1Ek9VjXWngaIxU19s1dAmSK0=";
   };
 
   buildInputs = [
