From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] stevenblack-hosts:fix formatting
Date: Fri, 14 Feb 2020 13:11:27 +0000
Message-ID: <80113.patch.abe8f500d07a@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/abe8f500d07a0f49373cd12207bdbed987280863
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f95b2556c71..00913082f7fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6469,7 +6469,7 @@ in
     tex = texlive.combined.scheme-small;
   };
 
-  StevenBlack-hosts = callPackage ../applications/networking/StevenBlack-hosts {};
+  stevenblack-hosts = callPackage ../applications/networking/StevenBlack-hosts { };
 
   sleuthkit = callPackage ../tools/system/sleuthkit {};
 
