From: "Michael Roitzsch" <reactorcontrol@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: 5.0.2 -> 5.0.3
Date: Mon, 09 Sep 2019 08:45:13 +0000
Message-ID: <68346.patch.d70a3118101d@nixpkgs.nixlore.dev>
In-Reply-To: <68346@nixpkgs.nixlore.dev>
References: <68346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68346/commits/d70a3118101d3ea34101757813e96fe2a3a2a21f
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index c9698fcad9b4..96ad286aa506 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -33,7 +33,7 @@
 }:
 
 let
-  v_base = "5.0.2";
+  v_base = "5.0.3";
   version = "${v_base}-RELEASE";
   version_friendly = "${v_base}";
 
@@ -75,7 +75,7 @@ let
     };
     pm = fetch {
       repo = "swift-package-manager";
-      sha256 = "1mnywlm7i2mbp16q0rskskvnbx1ap8lchwr8q3gx0xs3b2fs6chh";
+      sha256 = "0azkia6ynk8m6r65slj6vdbf787n323w9b2aq6b9402lqx3gnkjf";
     };
     xctest = fetch {
       repo = "swift-corelibs-xctest";
@@ -83,7 +83,7 @@ let
     };
     foundation = fetch {
       repo = "swift-corelibs-foundation";
-      sha256 = "1wys4xh7f6c7yjf210x41n2krmyi2qj1wpxbv0p48d230va1azj1";
+      sha256 = "1mspffwlvsq1fhhp5hkgg92igdi5zwlkaz0jmkrw6gxg6rkrcgb9";
     };
     libdispatch = fetch {
       repo = "swift-corelibs-libdispatch";
@@ -92,7 +92,7 @@ let
     };
     swift = fetch {
       repo = "swift";
-      sha256 = "0fsq1y8dz4ssn90akvzj36cqyblalb09bjzy4ikqn67mb5x99wpb";
+      sha256 = "0lgkzm99qcz7l4qdg3ffb4sax8zc3m75jjasinv597h8abd2701m";
     };
   };
 
