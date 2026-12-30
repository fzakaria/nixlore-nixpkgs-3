From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopewars: 1.7.0 -> 1.7.1
Date: Wed, 30 Dec 2026 13:26:41 +0000
Message-ID: <609426.patch.231577544a0b@nixpkgs.nixlore.dev>
In-Reply-To: <609426@nixpkgs.nixlore.dev>
References: <609426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609426/commits/231577544a0b770792ba4d1f24ea8513cfa4983b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dopewars/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
index 1ff1f23ae80b..532b6a8c7f67 100644
--- a/pkgs/by-name/do/dopewars/package.nix
+++ b/pkgs/by-name/do/dopewars/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dopewars";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "benmwebb";
     repo = "dopewars";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SDrYkASLqr/wXyRmu449OeBCBsZSHZCrIO0MUnND+Ho=";
+    hash = "sha256-3VhpjnuS8kxjvBEOixU/Gk71W4KptYcJQyrFEv+sWic=";
   };
 
   nativeBuildInputs = [
