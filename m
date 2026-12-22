From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] got: 0.131 -> 0.130
Date: Tue, 22 Dec 2026 17:09:53 +0000
Message-ID: <606037.patch.da121e8cd38e@nixpkgs.nixlore.dev>
In-Reply-To: <606037@nixpkgs.nixlore.dev>
References: <606037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606037/commits/da121e8cd38ebe35fa6d3e4695671ce389589d6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/got/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
index fafb4f0c7a4a..f4085ac52bcb 100644
--- a/pkgs/by-name/go/got/package.nix
+++ b/pkgs/by-name/go/got/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "got";
-  version = "0.131";
+  version = "0.130";
 
   src = fetchurl {
     url = "https://gameoftrees.org/releases/portable/got-portable-${finalAttrs.version}.tar.gz";
-    hash = "sha256-fAzeQgH+qjmNHpv4qLtpe7ObLfugWjF9n64g8bGbUfE=";
+    hash = "sha256-k4MH3q09L0wR5CTploIc6pdt1t5JSBVyFEdQGUS9JRw=";
   };
 
   nativeBuildInputs = [
