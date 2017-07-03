From: "Frederik Rietdijk" <freddyrietdijk@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update all-packages.nix
Date: Mon, 03 Jul 2017 20:58:58 +0000
Message-ID: <27102.patch.108a384e0f13@nixpkgs.nixlore.dev>
In-Reply-To: <27102@nixpkgs.nixlore.dev>
References: <27102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27102/commits/108a384e0f13d363c993823ffc0144eb22aa22e6
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29ce1665758a..5459a96e5035 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4525,7 +4525,6 @@ with pkgs;
 
   urlscan = callPackage ../applications/misc/urlscan {
     pythonPackages = python3Packages;
-    urwid = python3Packages.urwid;
   };
 
   urlview = callPackage ../applications/misc/urlview {};
