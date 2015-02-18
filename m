From: "bstrik" <dutchman55@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Dockapp for windowmanager windowmaker
Date: Wed, 18 Feb 2015 19:25:21 +0000
Message-ID: <6441.patch.314a2d12ccde@nixpkgs.nixlore.dev>
In-Reply-To: <6441@nixpkgs.nixlore.dev>
References: <6441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6441/commits/314a2d12ccdeaf4d161f35d940ae5811024634e7
X-GitHub-Login: bstrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f36af7e8432b..2457280153af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11713,6 +11713,8 @@ let
 
   windowmaker = callPackage ../applications/window-managers/windowmaker { };
 
+  wmcalclock = callPackage ../applications/window-managers/windowmaker/dockapps/wmcalclock.nix { };
+
   winswitch = callPackage ../tools/X11/winswitch { };
 
   wings = callPackage ../applications/graphics/wings {
