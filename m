From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustRegistry: 2017-08-24 -> 2017-08-27
Date: Mon, 28 Aug 2017 23:43:54 +0000
Message-ID: <28663.patch.4adee2534a6b@nixpkgs.nixlore.dev>
In-Reply-To: <28663@nixpkgs.nixlore.dev>
References: <28663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28663/commits/4adee2534a6b4ec48a72ff31bb6c2c87c3cd75e1
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index f49b1e444e50..2bc4ea967054 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,13 +7,13 @@
 { stdenv, fetchFromGitHub, git }:
 
 stdenv.mkDerivation {
-  name = "rustRegistry-2017-08-24";
+  name = "rustRegistry-2017-08-27";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "crates.io-index";
-    rev = "53fd44d796ca10ec0a5a9b657d8c7f8964695a49";
-    sha256 = "1ppg3q001ypdh6w0ymhkcilr5gyr2pnrha9vdixa0gzgw06k7k0s";
+    rev = "2f344732d240aaa8b5090f0c280ea05382a1c8cb";
+    sha256 = "19h8znbmq2skcrzmc0rcn1c6m3qqb58v8qfh8svkvmihhzpkmhmv";
   };
   phases = [ "unpackPhase" "installPhase" ];
   installPhase = ''
