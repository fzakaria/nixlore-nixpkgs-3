From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mono: set 4.8 as default for `mono4`
Date: Sat, 10 Mar 2018 00:12:27 +0000
Message-ID: <36711.patch.f2b1261ee13b@nixpkgs.nixlore.dev>
In-Reply-To: <36711@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711/commits/f2b1261ee13b656feb442454c81809c690a31468
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3b4b8800942..b1560542a5f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6578,7 +6578,7 @@ with pkgs;
 
   mono = mono4;
 
-  mono4 = mono40;
+  mono4 = mono48;
 
   mono40 = callPackage ../development/compilers/mono/4.0.nix {
     inherit (darwin) libobjc;
