From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.LWPAuthenOAuth: fix meta.license
Date: Sat, 11 Nov 2017 14:20:43 +0000
Message-ID: <31523.patch.2a3c7a7d6d90@nixpkgs.nixlore.dev>
In-Reply-To: <31523@nixpkgs.nixlore.dev>
References: <31523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31523/commits/2a3c7a7d6d907f1c01d8e0174bff709c12b377b9
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after ff1d281e557d84a8341e62f89ffbeb0748b455ba
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 56ecb6645fd9..8ccb2b944084 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8189,7 +8189,7 @@ let self = _self // overrides; _self = with self; {
     propagatedBuildInputs = [ LWP URI ];
     meta = {
       description = "Generate signed OAuth requests";
-      license = stdenv.lib.licenses.unknown;
+      license = "unknown";
     };
   };
 
