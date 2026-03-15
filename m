From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libndctl: 83 -> 86
Date: Sun, 15 Mar 2026 04:23:50 +0000
Message-ID: <499986.patch.a3f2832b19e5@nixpkgs.nixlore.dev>
In-Reply-To: <499986@nixpkgs.nixlore.dev>
References: <499986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499986/commits/a3f2832b19e5140411a98004295cbf294cc7b1a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libndctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libndctl/package.nix b/pkgs/by-name/li/libndctl/package.nix
index 8c5d570d810a..834aa78994dd 100644
--- a/pkgs/by-name/li/libndctl/package.nix
+++ b/pkgs/by-name/li/libndctl/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libndctl";
-  version = "83";
+  version = "86";
 
   src = fetchFromGitHub {
     owner = "pmem";
     repo = "ndctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xhTZyRAQNomVyHCPUBwmM0Uuu1sMngTIJm8MF0gnRLk=";
+    hash = "sha256-W6cXoYF4fRO9+v31W2HaSJ2i+1wfpFVVZbPeAO5VKn0=";
   };
 
   patches = lib.optionals (!stdenv.hostPlatform.isGnu) [
