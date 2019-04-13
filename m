From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] patchutils: use 0.3.4 by default
Date: Sat, 13 Apr 2019 21:25:37 +0000
Message-ID: <59422.patch.7de2e3ceb4d2@nixpkgs.nixlore.dev>
In-Reply-To: <59422@nixpkgs.nixlore.dev>
References: <59422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59422/commits/7de2e3ceb4d20c5f4e6bbcca6fb58022fbb5e3f1
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0291fccab145..cc3087cc31be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4881,7 +4881,7 @@ in
 
   parcellite = callPackage ../tools/misc/parcellite { };
 
-  patchutils = patchutils_0_3_3;
+  patchutils = patchutils_0_3_4;
 
   patchutils_0_3_4 = callPackage ../tools/text/patchutils/0.3.4.nix { };
 
