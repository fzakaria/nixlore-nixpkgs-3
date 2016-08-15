From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: bump default to 4.6
Date: Mon, 15 Aug 2016 02:37:01 +0000
Message-ID: <17744.patch.d0e77c871a6a@nixpkgs.nixlore.dev>
In-Reply-To: <17744@nixpkgs.nixlore.dev>
References: <17744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17744/commits/d0e77c871a6a01fc0927dc919124b6c343dd46b7
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc94f85e1e2f..c67b4f6ac5df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11303,7 +11303,7 @@ in
   };
 
   # The current default kernel / kernel modules.
-  linuxPackages = self.linuxPackages_4_4;
+  linuxPackages = self.linuxPackages_4_6;
   linux = self.linuxPackages.kernel;
 
   # Update this when adding the newest kernel major version!
