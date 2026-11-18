From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uclibc-ng: 1.0.59 -> 1.0.61
Date: Wed, 18 Nov 2026 23:55:09 +0000
Message-ID: <590164.patch.7342bb703636@nixpkgs.nixlore.dev>
In-Reply-To: <590164@nixpkgs.nixlore.dev>
References: <590164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590164/commits/7342bb7036364b9c510404564e93ab694c8cff4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclibc-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index bb7ec4230d17..7d8b9106ea56 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -69,13 +69,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "uclibc-ng";
-  version = "1.0.59";
+  version = "1.0.61";
 
   src = fetchFromGitHub {
     owner = "wbx-github";
     repo = "uclibc-ng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x5uQlzxkO+sRBYQCYX016iGT0VgjYu0U1vHlnS3it50=";
+    hash = "sha256-eZm+q7aHah0gZ8rGEsQDZcSSHYGmCkXkQSfmcxqpZRk=";
   };
 
   configurePhase = ''
