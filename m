From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] typo fix
Date: Sat, 24 Jan 2015 22:12:45 +0000
Message-ID: <5940.patch.0caeb839e50f@nixpkgs.nixlore.dev>
In-Reply-To: <5940@nixpkgs.nixlore.dev>
References: <5940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5940/commits/0caeb839e50f655d832ad59b6176a937ecfa4a2c
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 999f1e166d6a..ea35d128d8ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10477,7 +10477,7 @@ let
 
   mcomix = callPackage ../applications/graphics/mcomix { };
 
-  mendeley = callPackage ../application/office/mendeley { };
+  mendeley = callPackage ../applications/office/mendeley { };
 
   mercurial = callPackage ../applications/version-management/mercurial {
     inherit (pythonPackages) curses docutils;
