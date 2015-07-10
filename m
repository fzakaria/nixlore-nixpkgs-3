From: "John Chee" <cheecheeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fzf: add magnetophon as a maintainer
Date: Fri, 10 Jul 2015 01:10:05 +0000
Message-ID: <8731.patch.ec6e64a371f4@nixpkgs.nixlore.dev>
In-Reply-To: <8731@nixpkgs.nixlore.dev>
References: <8731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8731/commits/ec6e64a371f41887c45c23a9a693cfe586e0616f
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fzf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 938a72b74a79..6b703a3e902b 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -28,5 +28,6 @@ buildGoPackage rec {
     homepage = https://github.com/junegunn/fzf;
     description = "A command-line fuzzy finder written in Go";
     license = licenses.mit;
+    maintainers = [ maintainers.magnetophon ];
   };
 }
