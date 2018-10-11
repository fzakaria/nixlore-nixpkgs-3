From: "Patrick Gordon" <pgpatrickgordon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] re-add fix-commit from @fpletz
Date: Thu, 11 Oct 2018 14:39:46 +0000
Message-ID: <48214.patch.90e2114e1537@nixpkgs.nixlore.dev>
In-Reply-To: <48214@nixpkgs.nixlore.dev>
References: <48214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48214/commits/90e2114e153783844f29164e89aaa290a21ef5de
X-GitHub-Login: avagordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8fd9e855f7e..29d44a10903d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12700,6 +12700,8 @@ with pkgs;
 
   yajl = callPackage ../development/libraries/yajl { };
 
+  yojimbo = callPackage ../development/libraries/yojimbo { };
+
   yubioath-desktop = callPackage ../applications/misc/yubioath-desktop { };
 
   yubico-piv-tool = callPackage ../tools/misc/yubico-piv-tool { };
