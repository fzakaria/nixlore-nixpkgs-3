From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] fixup issues with review suggestions
Date: Thu, 23 Apr 2020 00:09:22 +0000
Message-ID: <85827.patch.b590d7ad1d96@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/b590d7ad1d96bf31287d3b65e0828dba754df97a
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/resholve.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index 1ba2535fedcb..b3b8855e86c0 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -49,7 +49,7 @@ python27Packages.buildPythonApplication {
   '';
 
   installPhase = ''
-    install -dm 755 resholve $out/bin/
+    install -Dm755 resholve $out/bin/resholve
     installManPage resholve.1
   '';
 
