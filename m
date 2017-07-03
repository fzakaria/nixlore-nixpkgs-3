From: "Frederik Rietdijk" <freddyrietdijk@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update all-packages.nix
Date: Mon, 03 Jul 2017 20:59:00 +0000
Message-ID: <27102.patch.3770ca88519f@nixpkgs.nixlore.dev>
In-Reply-To: <27102@nixpkgs.nixlore.dev>
References: <27102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27102/commits/3770ca88519fda151a3d73ca8580aeb7af9a14e8
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5459a96e5035..b30beb4551f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4523,9 +4523,7 @@ with pkgs;
 
   uriparser = callPackage ../development/libraries/uriparser {};
 
-  urlscan = callPackage ../applications/misc/urlscan {
-    pythonPackages = python3Packages;
-  };
+  urlscan = callPackage ../applications/misc/urlscan { };
 
   urlview = callPackage ../applications/misc/urlview {};
 
