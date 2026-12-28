From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt-llm: 0.9.0 -> 0.11.0
Date: Mon, 28 Dec 2026 14:01:09 +0000
Message-ID: <608499.patch.262c81c2ffa2@nixpkgs.nixlore.dev>
In-Reply-To: <608499@nixpkgs.nixlore.dev>
References: <608499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608499/commits/262c81c2ffa232601f7079f1489645f8dad682b4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jesdga95/basalt/compare/v0.9.0...v0.11.0

Changelog: https://github.com/jesdga95/basalt/releases/tag/v0.11.0
---
 pkgs/by-name/ba/basalt-llm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basalt-llm/package.nix b/pkgs/by-name/ba/basalt-llm/package.nix
index 40408db13adc..59c4d2458296 100644
--- a/pkgs/by-name/ba/basalt-llm/package.nix
+++ b/pkgs/by-name/ba/basalt-llm/package.nix
@@ -41,7 +41,7 @@ let
 in
 backendStdenv.mkDerivation (finalAttrs: {
   pname = "basalt-llm";
-  version = "0.9.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -50,7 +50,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "jesdga95";
     repo = "basalt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pVc6uPl8KPRC6PIdchGhMiiU0kIm5lKJccZl5Tof8s4=";
+    hash = "sha256-SBGgMr8dFqjpqv6jgAZiVTG3oJzPfXgNJAOaTzDZ9BY=";
   };
 
   nativeBuildInputs = [
