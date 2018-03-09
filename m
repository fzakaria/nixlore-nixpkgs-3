From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 17.11 -> 18.03
Date: Fri, 09 Mar 2018 20:07:55 +0000
Message-ID: <36688.patch.714eff4d2cc9@nixpkgs.nixlore.dev>
In-Reply-To: <36688@nixpkgs.nixlore.dev>
References: <36688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36688/commits/714eff4d2cc9dea7d83da314e697b9fa23fe73a5
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- Warning: no binary found that responded to help or version flags. (This warning appears even if the package isn't expected to have binaries.)
- found 18.03 with grep in /nix/store/hpmghy84jrj0imp74fsw4p1k4d5h75iy-shotcut-18.03
- found 18.03 in filename of file in /nix/store/hpmghy84jrj0imp74fsw4p1k4d5h75iy-shotcut-18.03
---
 pkgs/applications/video/shotcut/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
index 6b1389c97ab0..97d185fad3f4 100644
--- a/pkgs/applications/video/shotcut/default.nix
+++ b/pkgs/applications/video/shotcut/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   name = "shotcut-${version}";
-  version = "17.11";
+  version = "18.03";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     rev = "v${version}";
-    sha256 = "1bw2cjpzycddxi9b21haiaslv0ikia85wwgkfm2xl2m15w5j8510";
+    sha256 = "0c8mi6hm0iwdnq30aizp9bbfx6vl1qcyp4h3clb2q8dkywijd08f";
   };
 
   enableParallelBuilding = true;
