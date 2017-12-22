From: "aprokurov" <34094162+aprokurov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added a gstreamer ind dependencies
Date: Fri, 22 Dec 2017 12:54:13 +0000
Message-ID: <32975.patch.b88aa5e18e42@nixpkgs.nixlore.dev>
In-Reply-To: <32975@nixpkgs.nixlore.dev>
References: <32975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32975/commits/b88aa5e18e42a3e12de3aafc0cef80119036e02f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added gstreamer in dependencies. Gstreamer used to play music from url.
---
 pkgs/applications/audio/rhythmbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/rhythmbox/default.nix b/pkgs/applications/audio/rhythmbox/default.nix
index 534fd2f0edb1..f10e5ac8454f 100644
--- a/pkgs/applications/audio/rhythmbox/default.nix
+++ b/pkgs/applications/audio/rhythmbox/default.nix
@@ -2,6 +2,7 @@
 , python3
 , perl
 , perlPackages
+, gstreamer
 , gtk3
 , intltool
 , libsoup
