From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] revert previous review suggestion
Date: Thu, 23 Apr 2020 00:09:16 +0000
Message-ID: <85827.patch.b74172854d47@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/b74172854d47021d145a836b71dd3654c11e8766
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/misc/resholve/resholve.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index 28e1bf67bc83..0f51820cc102 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -38,7 +38,6 @@ python27Packages.buildPythonApplication {
   inherit version;
   src = rSrc;
   format = "other";
-  disabled = !python27Packages.isPy27;
 
   nativeBuildInputs = [ installShellFiles ];
 
