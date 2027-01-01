From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] munin: 2.0.79 -> 2.0.80
Date: Fri, 01 Jan 2027 00:38:59 +0000
Message-ID: <609999.patch.29877ebabe38@nixpkgs.nixlore.dev>
In-Reply-To: <609999@nixpkgs.nixlore.dev>
References: <609999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609999/commits/29877ebabe38cf829a4f54dac7344c9dd957d629
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/munin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/munin/package.nix b/pkgs/by-name/mu/munin/package.nix
index 588ce337c30f..3a5b35ea06d8 100644
--- a/pkgs/by-name/mu/munin/package.nix
+++ b/pkgs/by-name/mu/munin/package.nix
@@ -16,14 +16,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.0.79";
+  version = "2.0.80";
   pname = "munin";
 
   src = fetchFromGitHub {
     owner = "munin-monitoring";
     repo = "munin";
     rev = finalAttrs.version;
-    sha256 = "sha256-44092VWR2NLqmStC7sPd9OhMLuhmr2w+oeICnhZXQRc=";
+    sha256 = "sha256-DyDxwW6xpLYi0/Afq0FoE8yd6meGeaS15C39ndW6DUI=";
   };
 
   nativeBuildInputs = [
