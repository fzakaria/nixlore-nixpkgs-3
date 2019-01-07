From: "KireevArtur" <kireev.artur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ksh added
Date: Mon, 07 Jan 2019 14:22:15 +0000
Message-ID: <53564.patch.8139fa2b08c9@nixpkgs.nixlore.dev>
In-Reply-To: <53564@nixpkgs.nixlore.dev>
References: <53564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53564/commits/8139fa2b08c99a48c4f7b5f2110a4cf61c097b30
X-GitHub-Login: kaven96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6815da9c3fe5..2de6dcf688bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6521,7 +6521,9 @@ in
   fish-foreign-env = callPackage ../shells/fish/fish-foreign-env { };
 
   ion = callPackage ../shells/ion { };
-
+  
+  ksh = callPackage ../shells/ksh { };
+  
   mksh = callPackage ../shells/mksh { };
 
   oh = callPackage ../shells/oh { };
