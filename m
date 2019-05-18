From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] compton-git: Remove new_backends option
Date: Sat, 18 May 2019 16:52:50 +0000
Message-ID: <61681.patch.a103fd133c60@nixpkgs.nixlore.dev>
In-Reply-To: <61681@nixpkgs.nixlore.dev>
References: <61681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61681/commits/a103fd133c6072528d7e3054626813fd239073c3
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was removed in "Let old/new backends co-exist"
b0c5db9f5aa500dc3568cc6fe68493df98794d4d
---
 pkgs/applications/window-managers/compton/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/window-managers/compton/default.nix b/pkgs/applications/window-managers/compton/default.nix
index 3b357edd607b..f491acd796f5 100644
--- a/pkgs/applications/window-managers/compton/default.nix
+++ b/pkgs/applications/window-managers/compton/default.nix
@@ -97,7 +97,6 @@ let
     NIX_CFLAGS_COMPILE = [ "-fno-strict-aliasing" ];
 
     mesonFlags = [
-      "-Dnew_backends=true"
       "-Dbuild_docs=true"
     ];
 
