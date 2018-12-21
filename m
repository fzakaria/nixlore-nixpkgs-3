From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu: 59.1 -> 63.1
Date: Fri, 21 Dec 2018 16:15:56 +0000
Message-ID: <52632.patch.981644d47765@nixpkgs.nixlore.dev>
In-Reply-To: <52632@nixpkgs.nixlore.dev>
References: <52632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52632/commits/981644d47765c601aac5f65e46eaa6fe242c106d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eeab1784f999..48e2521735d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10412,7 +10412,7 @@ in
       stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
     }));
 
-  icu = icu59;
+  icu = icu63;
 
   id3lib = callPackage ../development/libraries/id3lib { };
 
