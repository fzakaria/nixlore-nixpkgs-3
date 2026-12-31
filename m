From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtbloader: 1.4.0 -> 1.5.6
Date: Thu, 31 Dec 2026 00:48:24 +0000
Message-ID: <609651.patch.00d880e1a4bb@nixpkgs.nixlore.dev>
In-Reply-To: <609651@nixpkgs.nixlore.dev>
References: <609651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609651/commits/00d880e1a4bbf6fce5695b49f78b388965607baf
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/dt/dtbloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dt/dtbloader/package.nix b/pkgs/by-name/dt/dtbloader/package.nix
index 8060a3da10de..a8ef9de02055 100644
--- a/pkgs/by-name/dt/dtbloader/package.nix
+++ b/pkgs/by-name/dt/dtbloader/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dtbloader";
-  version = "1.4.0";
+  version = "1.5.6";
 
   src = fetchFromGitHub {
     owner = "TravMurav";
     repo = "dtbloader";
     tag = finalAttrs.version;
-    hash = "sha256-qU7KB5oRd24rFN26kUhLYrG9VRakNuX8R0hWF0mVgvc=";
+    hash = "sha256-kueInunYSKDUI+oYHHMBg17ZJac7gndP3pQUJdfWlxI=";
     fetchSubmodules = true;
   };
 
