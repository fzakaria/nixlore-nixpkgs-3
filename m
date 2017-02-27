From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] qt5: 5.6.2 -> 5.7.1
Date: Mon, 27 Feb 2017 14:20:57 +0000
Message-ID: <23239.patch.6542ea7f3102@nixpkgs.nixlore.dev>
In-Reply-To: <23239@nixpkgs.nixlore.dev>
References: <23239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23239/commits/6542ea7f3102dcde476b102cb5cb7fb99f75e852
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b46121b8c3e6..b477a9df8320 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9346,8 +9346,8 @@ with pkgs;
 
   libsForQt57 = recurseIntoAttrs (lib.makeScope qt57.newScope mkLibsForQt5);
 
-  qt5 = qt56;
-  libsForQt5 = libsForQt56;
+  qt5 = qt57;
+  libsForQt5 = libsForQt57;
 
   qt5ct = libsForQt5.callPackage ../tools/misc/qt5ct { };
 
