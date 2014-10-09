From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/96] Doh
Date: Thu, 09 Oct 2014 10:28:22 +0000
Message-ID: <4433.patch.9237e86d9979@nixpkgs.nixlore.dev>
In-Reply-To: <4433@nixpkgs.nixlore.dev>
References: <4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4433/commits/9237e86d9979e6e6d510bade6ab87f5707c54ffc
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2f11d0b135e..a4f275e3c6e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7785,10 +7785,6 @@ let
     linuxHeaders = linuxHeaders_3_14;
   };
 
-  systemd_test = callPackage ../os-specific/linux/systemd/test.nix {
-    linuxHeaders = linuxHeaders_3_14;
-  };
-
   systemtap = callPackage ../development/tools/profiling/systemtap {
     inherit (gnome) libglademm;
   };
