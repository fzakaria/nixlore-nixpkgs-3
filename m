From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] ksysguard: fix evaluation error
Date: Sat, 05 Nov 2016 19:53:43 +0000
Message-ID: <20197.patch.344723265455@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197/commits/344723265455f8290fb9e7e7fd65668a1e78970e
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f74d48e9fe7095244bb730dc5501321eedbd1719)
---
 pkgs/desktops/kde-5/plasma/ksysguard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/kde-5/plasma/ksysguard.nix b/pkgs/desktops/kde-5/plasma/ksysguard.nix
index d38f0ed10bc5..f7e5cced708a 100644
--- a/pkgs/desktops/kde-5/plasma/ksysguard.nix
+++ b/pkgs/desktops/kde-5/plasma/ksysguard.nix
@@ -3,7 +3,7 @@
   ecm, kdoctools,
   lm_sensors,
   kconfig, kcoreaddons, kdelibs4support, ki18n, kiconthemes, kitemviews,
-  knewstuff, libksysguard, lm_sensors, qtwebkit
+  knewstuff, libksysguard, qtwebkit
 }:
 
 plasmaPackage {
