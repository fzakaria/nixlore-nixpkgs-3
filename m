From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ssb-patchwork: rename from patchwork
Date: Tue, 01 Jan 2019 22:02:10 +0000
Message-ID: <53156.patch.b247c450d983@nixpkgs.nixlore.dev>
In-Reply-To: <53156@nixpkgs.nixlore.dev>
References: <53156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53156/commits/b247c450d98348ece2517e3e8d653741f330a8bd
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 257ac9be1de3..199dde5eeeae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4776,7 +4776,7 @@ in
 
   patchbay = callPackage ../applications/networking/ssb/patchbay { };
 
-  patchwork = callPackage ../applications/networking/ssb/patchwork { };
+  ssb-patchwork = callPackage ../applications/networking/ssb/patchwork { };
 
   patchwork-classic = callPackage ../applications/networking/ssb/patchwork-classic { };
 
