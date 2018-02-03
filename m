From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <esz@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doom-bcc-git: Attribute naming convention
Date: Sat, 03 Feb 2018 23:13:45 +0000
Message-ID: <34572.patch.1394c852e253@nixpkgs.nixlore.dev>
In-Reply-To: <34572@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572/commits/1394c852e253e81e9a1112fd8347508bbe8c2c79
X-GitHub-Login: esoeylemez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09e4d0c85c9f..73be98fbb41f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1893,7 +1893,7 @@ with pkgs;
   };
   doomseeker = callPackage ../applications/misc/doomseeker { };
 
-  doom-bcc-git = callPackage ../games/zdoom/bcc-git.nix { };
+  doom-bcc = callPackage ../games/zdoom/bcc-git.nix { };
 
   slade = callPackage ../applications/misc/slade {
     wxGTK = wxGTK30;
