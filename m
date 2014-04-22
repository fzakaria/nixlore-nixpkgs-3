From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glibc_multi: fix typo
Date: Tue, 22 Apr 2014 23:00:10 +0000
Message-ID: <2354.patch.e11a71c3be4b@nixpkgs.nixlore.dev>
In-Reply-To: <2354@nixpkgs.nixlore.dev>
References: <2354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2354/commits/e11a71c3be4b73b18703719616fe407430e08ce7
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b9b77484d83..132e1d5849e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4445,7 +4445,7 @@ let
         ln -s $glibc32/lib $out/lib/32
         ln -s lib $out/lib64
 
-        # fixing ldd RLTLIST
+        # fixing ldd RLTDLIST
         rm $out/bin
         cp -rs $glibc64/bin $out
         chmod u+w $out/bin
