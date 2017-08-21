From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn 0.27.5 -> 0.28.4
Date: Mon, 21 Aug 2017 12:07:38 +0000
Message-ID: <28437.patch.6cce24201017@nixpkgs.nixlore.dev>
In-Reply-To: <28437@nixpkgs.nixlore.dev>
References: <28437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28437/commits/6cce24201017de7b27b9112199d20d7a4f5cc0cc
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index 8b6f751d3aa1..26c0fe281e78 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "yarn-${version}";
-  version = "0.27.5";
+  version = "0.28.4";
 
   src = fetchzip {
     url = "https://github.com/yarnpkg/yarn/releases/download/v${version}/yarn-v${version}.tar.gz";
-    sha256 = "0djjbdbwzlhdh6aww6awfl63nz72kj109kjxvmwk25x8dkvw795a";
+    sha256 = "12l1ljgzk45i24d9x7036hdrb8f46in93xfc2z4wq94wzm24s2za";
   };
 
   buildInputs = [makeWrapper nodejs];
