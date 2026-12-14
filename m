From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/49] boost193: 1.93.0-beta1 -> 1.93.0
Date: Mon, 14 Dec 2026 21:11:08 +0000
Message-ID: <602490.patch.17d521558b6b@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/17d521558b6bb3d244915b2e8b388c576198f802
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211108.qHiGlDaaCGj36BtKGYmNEwy5m-1Zmwq1G24WWsSMfNU@z>

It's properly released now.
---
 pkgs/development/libraries/boost/1.93.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/boost/1.93.nix b/pkgs/development/libraries/boost/1.93.nix
index edbdb56f5e25..1dc8d3c65097 100644
--- a/pkgs/development/libraries/boost/1.93.nix
+++ b/pkgs/development/libraries/boost/1.93.nix
@@ -7,10 +7,10 @@
 callPackage ./generic.nix (
   args
   // {
-    version = "1.93.0-beta1";
+    version = "1.93.0";
     src = fetchurl {
-      url = "https://archives.boost.io/beta/1.93.0.beta1/source/boost_1_93_0_b1.tar.bz2";
-      hash = "sha256-0ZURX0iM8aMGcKAFln8oqTNHHwAVHk7vN7Y+CF9gUo0=";
+      url = "https://archives.boost.io/release/1.93.0/source/boost_1_93_0.tar.bz2";
+      hash = "sha256-85ipJxw2PHprtR9Xc025Im3YqJviutZ5K6kGyeWw/rs=";
     };
   }
 )
