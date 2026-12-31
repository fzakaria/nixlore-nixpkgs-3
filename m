From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute2: 7.3.0 -> 7.4.0
Date: Thu, 31 Dec 2026 18:36:26 +0000
Message-ID: <609918.patch.a66dae0d1ac9@nixpkgs.nixlore.dev>
In-Reply-To: <609918@nixpkgs.nixlore.dev>
References: <609918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609918/commits/a66dae0d1ac97806932b660a2f7e4266cc9b77de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iproute2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index c6acb58e7259..83df153cdde3 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iproute2";
-  version = "7.3.0";
+  version = "7.4.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/net/iproute2/iproute2-${finalAttrs.version}.tar.xz";
-    hash = "sha256-XBeJ0pC7oEimE17Rq4GwQC3Q+1KNHxQhdlxCsfw9Yok=";
+    hash = "sha256-Su7JLhmX6KAe1n3TZ38kPdjENC+XLoLnzVff2tkuwlA=";
   };
 
   postPatch = ''
