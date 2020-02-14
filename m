From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] spyder_3_3_4 into top_level
Date: Fri, 14 Feb 2020 03:17:20 +0000
Message-ID: <80084.patch.740795667b5d@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084/commits/740795667b5d2b066056b05e86fea792469f3534
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90ff9b43ee15..fe49b3b343fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1459,6 +1459,7 @@ in {
 
   spyder-kernels = callPackage ../development/python-modules/spyder-kernels {};
   spyder = callPackage ../development/python-modules/spyder {};
+  spyder_3_3_4 = callPackage ../development/python-modules/spyder/spyder_3_3_4.nix {};
 
   tenacity = callPackage ../development/python-modules/tenacity { };
 
