From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] renode-unstable-bin: 1.17.0+20261026git04cafbb29 -> 1.17.1+20261130git7999bc117
Date: Thu, 26 Nov 2026 14:41:59 +0000
Message-ID: <593662.patch.9a88e50151dc@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/9a88e50151dc0ecf1f8d8989c79943eb1bd89d03
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144159.eVC5nYJEP0NixdY_E1JX_nddae3Ldp0TZ1Wl4HgleQQ@z>

---
 pkgs/by-name/re/renode-unstable-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
index 9c89bf9da81e..c9b5eda1f10e 100644
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -6,11 +6,11 @@
 renode-bin.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
-    version = "1.17.0+20261026git04cafbb29";
+    version = "1.17.1+20261130git7999bc117";
 
     src = fetchurl {
       url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
-      hash = "sha256-phgMaYgn/MIcxS3cH5L47NsLmb/vWoSBKo6D/U3pdXA=";
+      hash = "sha256-h4w2gJtFLgfX9MVf4uGZBtX13sW0eqOHbYlc/pYCHag=";
     };
 
     passthru.updateScript = ./update.sh;
