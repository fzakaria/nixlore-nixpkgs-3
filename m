From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.'@captainsafia/legit': create 'legit' as top-level alias
Date: Sun, 05 Mar 2017 07:48:21 +0000
Message-ID: <23509.patch.2042db8636c3@nixpkgs.nixlore.dev>
In-Reply-To: <23509@nixpkgs.nixlore.dev>
References: <23509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23509/commits/2042db8636c3e97f1ccdff34b5f6d04d669c4af1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 217137c210f2..f1952f43417a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8031,6 +8031,8 @@ with pkgs;
 
   lmdb = callPackage ../development/libraries/lmdb { };
 
+  legit = nodePackages."@captainsafia/legit";
+
   levmar = callPackage ../development/libraries/levmar { };
 
   leptonica = callPackage ../development/libraries/leptonica {
