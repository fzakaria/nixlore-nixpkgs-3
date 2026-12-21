From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubble: 1.20.5 -> 1.20.6
Date: Mon, 21 Dec 2026 14:52:07 +0000
Message-ID: <605572.patch.1b8586f9fae6@nixpkgs.nixlore.dev>
In-Reply-To: <605572@nixpkgs.nixlore.dev>
References: <605572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605572/commits/1b8586f9fae69a036f15dd9c2470eddedca3d782
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hu/hubble/package.nix b/pkgs/by-name/hu/hubble/package.nix
index 85897607a15f..002fc1abd0f4 100644
--- a/pkgs/by-name/hu/hubble/package.nix
+++ b/pkgs/by-name/hu/hubble/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "hubble";
-  version = "1.20.5";
+  version = "1.20.6";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "hubble";
     tag = "v${version}";
-    hash = "sha256-CshG6b6tRTnMRyt+MbNv/aOTucCcdog57UhFAJ2LRhA=";
+    hash = "sha256-wA0AenB6JKLWOmdM7a5O/XwOqazdwbYsD944xfeMdQ4=";
   };
 
   nativeBuildInputs = [
