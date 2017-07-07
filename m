From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove maintenance assignment of new package
Date: Fri, 07 Jul 2017 04:49:58 +0000
Message-ID: <27198.patch.28e03ad49d3c@nixpkgs.nixlore.dev>
In-Reply-To: <27198@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198/commits/28e03ad49d3c3d48f9fa09fca71cca2f58810f06
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/abc/libabc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
index 1b119e08caa9..8a92da2b0090 100644
--- a/pkgs/applications/science/logic/abc/libabc.nix
+++ b/pkgs/applications/science/logic/abc/libabc.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://people.eecs.berkeley.edu/~alanmi/abc/abc.htm";
     license     = stdenv.lib.licenses.mit;
     platforms   = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
+    maintainers = [ ];
   };
 }
