From: "bitmappergit" <30481775+bitmappergit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Tue, 11 Sep 2018 15:06:59 +0000
Message-ID: <46526.patch.52200df68d14@nixpkgs.nixlore.dev>
In-Reply-To: <46526@nixpkgs.nixlore.dev>
References: <46526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46526/commits/52200df68d1432280cadd146e9e44eacc7f12595
X-GitHub-Login: bitmappergit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved dollar sign
---
 pkgs/development/interpreters/dart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
index 02c695fc72da..fa8996f0fb56 100644
--- a/pkgs/development/interpreters/dart/default.nix
+++ b/pkgs/development/interpreters/dart/default.nix
@@ -26,11 +26,11 @@ let
       sha256 = "d67b8f8f9186e7d460320e6bce25ab343c014b6af4b2f61369ee83755d4da528";
     };
     "2.0.0-x86_64-linux" = fetchurl {
-      url = "{$stable}/${version}/sdk/dartsdk-linux-x64-release.zip";
+      url = "${stable}/${version}/sdk/dartsdk-linux-x64-release.zip";
       sha256 = "4014a1e8755d2d32cc1573b731a4a53acdf6dfca3e26ee437f63fe768501d336";
     };
     "2.0.0-i686-linux" = fetchurl {
-      url = "{$stable}/${version}/sdk/dartsdk-linux-ia32-release.zip";
+      url = "${stable}/${version}/sdk/dartsdk-linux-ia32-release.zip";
       sha256 = "3164a9de70bf11ab5b20af0d51c8b3303f2dce584604dce33bea0040bdc0bbba";
     };
     "2.0.0-dev.26.0-x86_64-linux" = fetchurl {
