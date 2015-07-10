From: "John Chee" <cheecheeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fzf: 0.9.13 -> 0.10.0
Date: Fri, 10 Jul 2015 01:10:06 +0000
Message-ID: <8731.patch.17c1428bfb9a@nixpkgs.nixlore.dev>
In-Reply-To: <8731@nixpkgs.nixlore.dev>
References: <8731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8731/commits/17c1428bfb9a5cb7cefeb378fb5fb4cb8301a5d8
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fzf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 6b703a3e902b..5692fc25a326 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -4,13 +4,13 @@ with goPackages;
 
 buildGoPackage rec {
   name = "fzf-${version}";
-  version = "0.9.13";
+  version = "0.10.0";
   goPackagePath = "github.com/junegunn/fzf";
   src = fetchFromGitHub {
     owner = "junegunn";
     repo = "fzf";
     rev = "${version}";
-    sha256 = "1m9zbf02d6i47c33jys9lr0krqfjk2dr8jzpfhnrb266qcdb27xi";
+    sha256 = "0dx9qwmcrnh31m2n75qmpj1dxm6rr6xsbazy4nwa3bzrb8y6svh2";
   };
 
   buildInputs = with goPackages; [
