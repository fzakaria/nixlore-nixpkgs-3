From: "koenigmaximilian" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] parity: 1.6.4 -> 1.6.5
Date: Tue, 28 Mar 2017 01:02:38 +0000
Message-ID: <24396.patch.3021d19c6589@nixpkgs.nixlore.dev>
In-Reply-To: <24396@nixpkgs.nixlore.dev>
References: <24396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24396/commits/3021d19c65898205445fe4e9849c0b561eb2ca5c
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/parity.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/altcoins/parity.nix b/pkgs/applications/altcoins/parity.nix
index d2699708b2e2..f151fc66bc4c 100644
--- a/pkgs/applications/altcoins/parity.nix
+++ b/pkgs/applications/altcoins/parity.nix
@@ -5,16 +5,16 @@ with rustPlatform;
 
 buildRustPackage rec {
   name = "parity-${version}";
-  version = "1.6.4";
+  version = "1.6.5";
 
   src = fetchFromGitHub {
     owner = "paritytech";
     repo = "parity";
-    rev = "1164193019243b76ca4a90e6feff83367bee311e";
-    sha256 = "198zjacipi7rljb533pcswxf50jdapgxavfx9c4nanpb2js496c3";
+    rev = "987390fb7d9f42a97c34aba254a8b9d8efd461d7";
+    sha256 = "19cn0yh043il3dwcg7x69paw2b5iqq6fb8lwrkarvnfvjsg6a39s";
   };
 
-  depsSha256 = "001765dqvrjb07vj3sh3r8lqwmgkbkkcp86n713l8qxa7qnsjddj";
+  depsSha256 = "0y07kjgyn4znw0xqmh5v10f1g7yk0lj81l1zyz2gwxz2wq8h54hr";
 
   buildInputs = [ perl openssl libudev ];
   nativeBuildInputs = [ pkgconfig ];
