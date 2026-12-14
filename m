From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] stevia: build with presage
Date: Mon, 14 Dec 2026 21:29:04 +0000
Message-ID: <602501.patch.03bcaa3d1703@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/03bcaa3d17037004432d380cc71fd5031dc377e3
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove duplicate hunspell in buildInputs.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/st/stevia/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index 5c599cfe5a7a..968cd866472a 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -23,6 +23,7 @@
   json-glib,
   libhandy,
   libxkbcommon,
+  presage,
   systemdLibs,
   directoryListingUpdater,
   dconf,
@@ -66,13 +67,13 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-devtools
     gnome-desktop
     gtk3
-    hunspell
     libsoup_3
     hunspell
     uim
     json-glib
     libhandy
     libxkbcommon
+    presage
     systemdLibs
     dconf
   ];
