From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rPackages: fix rtracklayer dependency
Date: Mon, 14 Nov 2016 02:56:31 +0000
Message-ID: <20400.patch.4e953932c910@nixpkgs.nixlore.dev>
In-Reply-To: <20400@nixpkgs.nixlore.dev>
References: <20400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20400/commits/4e953932c9101df458618cfc59a44a0dc74ba7ed
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5c05973095fd..effe2fd27030 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -376,7 +376,7 @@ let
     Rsubread = [ pkgs.zlib ];
     XVector = [ pkgs.zlib.dev ];
     Rsamtools = [ pkgs.zlib.dev ];
-    rtracklayer = [ pkgs.zlib ];
+    rtracklayer = [ pkgs.zlib.dev ];
     affyio = [ pkgs.zlib ];
     VariantAnnotation = [ pkgs.zlib ];
     snpStats = [ pkgs.zlib ];
