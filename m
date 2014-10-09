From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysocks: Fix license typo
Date: Thu, 09 Oct 2014 23:43:28 +0000
Message-ID: <4447.patch.309bfdd8a0f5@nixpkgs.nixlore.dev>
In-Reply-To: <4447@nixpkgs.nixlore.dev>
References: <4447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4447/commits/309bfdd8a0f5267278b69f7913e8d2224fbcf341
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13a8a07a7ef9..6c836dfb39d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6880,7 +6880,7 @@ let
 
     meta = {
       description = "SOCKS module for Python";
-      license     = licenses.bsd;
+      license     = licenses.bsd3;
       maintainers = [ maintainers.thoughtpolice ];
     };
   };
