From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypyllant: 0.9.19 -> 0.9.23b3
Date: Wed, 16 Dec 2026 20:53:59 +0000
Message-ID: <603405.patch.f5771d2c6d38@nixpkgs.nixlore.dev>
In-Reply-To: <603405@nixpkgs.nixlore.dev>
References: <603405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603405/commits/f5771d2c6d38bb9b7ae30218186e190fde8bbc12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216205359.SGwL8M88A9AccfrahBc5cutn8owveRN84SnJuKP_QA0@z>

---
 pkgs/development/python-modules/mypyllant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypyllant/default.nix b/pkgs/development/python-modules/mypyllant/default.nix
index 42a450dfcfc0..e70959250abd 100644
--- a/pkgs/development/python-modules/mypyllant/default.nix
+++ b/pkgs/development/python-modules/mypyllant/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mypyllant";
-  version = "0.9.19";
+  version = "0.9.23b3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "signalkraft";
     repo = "myPyllant";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-keY3pnfWB6e+cCSGeX0BS6lvYYEA5e7hdhlZM3rPCkI=";
+    hash = "sha256-nL7UfkA77QJ7W9T04wCqg5dx2FtNzyfyRAAV7YqWB4s=";
   };
 
   build-system = [
