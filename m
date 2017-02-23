From: "Eric Coissac" <eric.coissac@metabarcoding.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] New version of the diamond 0.8.36 package
Date: Thu, 23 Feb 2017 15:28:01 +0000
Message-ID: <23111.patch.c2c309536030@nixpkgs.nixlore.dev>
In-Reply-To: <23111@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111/commits/c2c309536030860ef478ffe5a43692a3a1e5d948
X-GitHub-Login: coissac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29caabbda57f..0527cc7d14a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17186,6 +17186,8 @@ with pkgs;
 
   bcftools = callPackage ../applications/science/biology/bcftools { };
 
+  diamond = callPackage ../applications/science/biology/diamond { };
+
   ecopcr = callPackage ../applications/science/biology/ecopcr { };
 
   emboss = callPackage ../applications/science/biology/emboss { };
