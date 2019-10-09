From: "Liam Diprose" <ldi30@uclive.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add ciso8601 to top-level
Date: Wed, 09 Oct 2019 08:08:12 +0000
Message-ID: <70837.patch.80c31121517d@nixpkgs.nixlore.dev>
In-Reply-To: <70837@nixpkgs.nixlore.dev>
References: <70837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70837/commits/80c31121517ddacebc0a78467d83d7ef98105535
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 670a7179bad9..3420e1733af4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1610,6 +1610,8 @@ in {
 
   circus = callPackage ../development/python-modules/circus {};
 
+  ciso8601 = callPackage ../development/python-modules/ciso8601 { };
+
   colorcet = callPackage ../development/python-modules/colorcet { };
 
   coloredlogs = callPackage ../development/python-modules/coloredlogs { };
