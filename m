From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <esz@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slade-git: Attribute naming convention
Date: Sat, 03 Feb 2018 23:07:33 +0000
Message-ID: <34571.patch.5fecc07932ef@nixpkgs.nixlore.dev>
In-Reply-To: <34571@nixpkgs.nixlore.dev>
References: <34571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34571/commits/5fecc07932efd31581c5288931cc1ca2819441fc
X-GitHub-Login: esoeylemez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03de8c1a44d0..6ce66d160276 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1897,7 +1897,7 @@ with pkgs;
     wxGTK = wxGTK30;
   };
 
-  slade-git = callPackage ../applications/misc/slade/git.nix {
+  sladeUnstable = callPackage ../applications/misc/slade/git.nix {
     wxGTK = wxGTK30;
   };
 
