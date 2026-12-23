From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memorymapping: fix version
Date: Wed, 23 Dec 2026 21:45:35 +0000
Message-ID: <606656.patch.ccc415a49252@nixpkgs.nixlore.dev>
In-Reply-To: <606656@nixpkgs.nixlore.dev>
References: <606656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606656/commits/ccc415a49252919446385bde5c0b51883a638677
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/memorymapping/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/memorymapping/default.nix b/pkgs/development/libraries/memorymapping/default.nix
index 03b92919cdda..d8cbf1481b9d 100644
--- a/pkgs/development/libraries/memorymapping/default.nix
+++ b/pkgs/development/libraries/memorymapping/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "memorymapping";
-  version = "unstable-2014-02-20";
+  version = "0-unstable-2014-02-20";
 
   src = fetchFromGitHub {
     owner = "NimbusKit";
