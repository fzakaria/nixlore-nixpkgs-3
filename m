From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3proxy: 1.0.5 -> 1.0.6
Date: Fri, 01 Jan 2027 07:58:38 +0000
Message-ID: <610074.patch.3201df743541@nixpkgs.nixlore.dev>
In-Reply-To: <610074@nixpkgs.nixlore.dev>
References: <610074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610074/commits/3201df743541c305f374bddf3443c01edd1cf8e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/3proxy/3proxy/compare/1.0.5...1.0.6
(cherry picked from commit de62ace9d8b8b6c7d71a797c92f1b65872d30fec)
---
 pkgs/by-name/_3/_3proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index a5aba024a48e..68973994148f 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "3proxy";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "3proxy";
     repo = "3proxy";
     tag = finalAttrs.version;
-    hash = "sha256-5ORUknG8lJPoEl06lb50yvgQFN6tra/lUlPMWwq54qA=";
+    hash = "sha256-BNq6kTaVZnv/iUMG77QfHIRoP23G6T0IteLwUpvwsYM=";
   };
 
   buildInputs = [
