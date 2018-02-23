From: "Carl Sverre" <accounts@carlsverre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sift: 0.8.0 -> 0.9.0
Date: Fri, 23 Feb 2018 04:22:54 +0000
Message-ID: <35376.patch.e09caecb0619@nixpkgs.nixlore.dev>
In-Reply-To: <35376@nixpkgs.nixlore.dev>
References: <35376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35376/commits/e09caecb0619ede0508b01d47186cb6c0bb78a11
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/sift/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/sift/default.nix b/pkgs/tools/text/sift/default.nix
index fd4cef27ba17..efa5e539bd14 100644
--- a/pkgs/tools/text/sift/default.nix
+++ b/pkgs/tools/text/sift/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "sift-${version}";
-  version = "0.8.0";
+  version = "0.9.0";
   rev = "v${version}";
 
   goPackagePath = "github.com/svent/sift";
@@ -11,7 +11,7 @@ buildGoPackage rec {
     inherit rev;
     owner = "svent";
     repo = "sift";
-    sha256 = "1nb042k420xr6000ipwhqn41vg8jfp6ghq4z7y1sjnndkrhclzm1";
+    sha256 = "0bgy0jf84z1c3msvb60ffj4axayfchdkf0xjnsbx9kad1v10g7i1";
   };
 
   goDeps = ./deps.nix;
