From: "Georges Dubus" <georges.dubus@numergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Made kde 4.14 the default kde
Date: Thu, 09 Oct 2014 12:26:59 +0000
Message-ID: <4436.patch.0e3911e92b33@nixpkgs.nixlore.dev>
In-Reply-To: <4436@nixpkgs.nixlore.dev>
References: <4436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4436/commits/0e3911e92b3310a220a24de91fbda1dc3757059c
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d72476fb463f..5178243ef9e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11236,7 +11236,7 @@ let
 
   kakasi = callPackage ../tools/text/kakasi { };
 
-  kde4 = recurseIntoAttrs pkgs.kde412;
+  kde4 = recurseIntoAttrs pkgs.kde414;
 
   kde4_next = recurseIntoAttrs( lib.lowPrioSet pkgs.kde414 );
 
