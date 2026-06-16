From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsasl: 2.2.3 -> 2.2.5
Date: Tue, 16 Jun 2026 13:21:49 +0000
Message-ID: <532323.patch.f25641a65ebd@nixpkgs.nixlore.dev>
In-Reply-To: <532323@nixpkgs.nixlore.dev>
References: <532323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532323/commits/f25641a65ebd163f90fb3b06f832972a3a90a03c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsasl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsasl/package.nix b/pkgs/by-name/gs/gsasl/package.nix
index 5847ea87dd42..f726bc2276b6 100644
--- a/pkgs/by-name/gs/gsasl/package.nix
+++ b/pkgs/by-name/gs/gsasl/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsasl";
-  version = "2.2.3";
+  version = "2.2.5";
 
   src = fetchurl {
     url = "mirror://gnu/gsasl/gsasl-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/uNsZqwS0y078pp7Na2PREt5lv42m52l02/WrmScaOs=";
+    hash = "sha256-35RRJIkFg7ktfTuXA/LPqafubEgRg1KkAJtRZfYhbb4=";
   };
 
   nativeBuildInputs = [
