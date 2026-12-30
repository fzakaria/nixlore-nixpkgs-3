From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchdogd: 4.1 -> 4.2
Date: Wed, 30 Dec 2026 09:29:48 +0000
Message-ID: <609357.patch.0715cbd225c7@nixpkgs.nixlore.dev>
In-Reply-To: <609357@nixpkgs.nixlore.dev>
References: <609357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609357/commits/0715cbd225c79bf3588e668040b2a88ae4ba1f97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchdogd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/watchdogd/package.nix b/pkgs/by-name/wa/watchdogd/package.nix
index d06ec172b7b2..42d9e8a66b9f 100644
--- a/pkgs/by-name/wa/watchdogd/package.nix
+++ b/pkgs/by-name/wa/watchdogd/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "watchdogd";
-  version = "4.1";
+  version = "4.2";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "watchdogd";
     rev = finalAttrs.version;
-    hash = "sha256-Q3j16hxDwusZdmIjHm/CVi7VrwRziPGERAvJ3F/Bvdg=";
+    hash = "sha256-LQW2vIK5jOI7beIr4x0HuqR4Zh9GkvroU4KCRaQzOw0=";
   };
 
   nativeBuildInputs = [
