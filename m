From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyper-haskell: 0.1.0.2 -> 0.2.1.0
Date: Fri, 10 Aug 2018 14:55:22 +0000
Message-ID: <44874.patch.e4c9f067a61b@nixpkgs.nixlore.dev>
In-Reply-To: <44874@nixpkgs.nixlore.dev>
References: <44874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44874/commits/e4c9f067a61b70cae8494eca01e4c6895c821dd2
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/hyper-haskell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/haskell/hyper-haskell/default.nix b/pkgs/development/tools/haskell/hyper-haskell/default.nix
index a2a049615b78..a1ca83192ec0 100644
--- a/pkgs/development/tools/haskell/hyper-haskell/default.nix
+++ b/pkgs/development/tools/haskell/hyper-haskell/default.nix
@@ -5,13 +5,13 @@ let
 
 in stdenv.mkDerivation rec {
   name = "hyper-haskell-${version}";
-  version = "0.1.0.2";
+  version = "0.2.1.0";
 
   src = fetchFromGitHub {
     owner = "HeinrichApfelmus";
     repo = "hyper-haskell";
     rev = "v${version}";
-    sha256 = "1k38h7qx12z7463z8466pji0nwfkp4qkg7q83kns2mzmwmw5jnmb";
+    sha256 = "14ll7n1lbj4dqdwjq7kg5js97qca2wi2lsbq25h99z77njqf3c3n";
   };
 
   propagatedBuildInputs = extra-packages;
