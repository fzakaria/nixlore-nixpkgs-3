From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simde: 0.8.2 -> 0.8.4
Date: Mon, 21 Dec 2026 20:17:06 +0000
Message-ID: <605689.patch.f48a964b2ae2@nixpkgs.nixlore.dev>
In-Reply-To: <605689@nixpkgs.nixlore.dev>
References: <605689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605689/commits/f48a964b2ae22e5012dbbb3b52d815af025b666a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221201706.SSWgGwk3GOYwt71giVqVIL3KmvZGkN7Qjpdx6CR-TrE@z>

---
 pkgs/by-name/si/simde/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simde/package.nix b/pkgs/by-name/si/simde/package.nix
index dabe255eb73c..1425872a4be2 100644
--- a/pkgs/by-name/si/simde/package.nix
+++ b/pkgs/by-name/si/simde/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simde";
-  version = "0.8.2";
+  version = "0.8.4";
 
   src = fetchFromGitHub {
     owner = "simd-everywhere";
     repo = "simde";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-igjDHCpKXy6EbA9Mf6peL4OTVRPYTV0Y2jbgYQuWMT4=";
+    hash = "sha256-s6RWDdjCn0d4sBkWgEw3eX07O9JTOCIIF9XSz38ezXw=";
   };
 
   nativeBuildInputs = [
