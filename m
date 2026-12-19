From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghcHEAD: 10.1.20260810 -> 10.1.20261219
Date: Sat, 19 Dec 2026 19:29:16 +0000
Message-ID: <604765.patch.c8ba624d6a5a@nixpkgs.nixlore.dev>
In-Reply-To: <604765@nixpkgs.nixlore.dev>
References: <604765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604765/commits/c8ba624d6a5af9b99ad8d897d91ce549535f526b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 628dc4f4c117..a4351f08fba1 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "10.1.20260810";
-  rev = "556db2f32f59ec2d3b1c225d24d677c60a695e3f";
-  sha256 = "sha256-lB4udTc9hQZEnldmvpllDkCtUVte65/ZMhZd7rf5xOY=";
+  version = "10.1.20261219";
+  rev = "59058fbf270c059176a610362dcf6a3159699bcd";
+  sha256 = "sha256-xdDjfCo5x0Ez6ceETurOSc7JG6/tU3hmjmU+B6K5bOk=";
 }
