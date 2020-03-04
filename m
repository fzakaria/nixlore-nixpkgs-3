From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toggledesktop: revert the invalid version update
Date: Wed, 04 Mar 2020 13:33:22 +0000
Message-ID: <81720.patch.1081cf59291c@nixpkgs.nixlore.dev>
In-Reply-To: <81720@nixpkgs.nixlore.dev>
References: <81720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81720/commits/1081cf59291c75ccca7363362d665332206c1363
X-GitHub-Login: int-index
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tha sha256 in src was not updated.
---
 pkgs/applications/misc/toggldesktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/toggldesktop/default.nix b/pkgs/applications/misc/toggldesktop/default.nix
index 8a2c320f0fa1..a0d663efb3cc 100644
--- a/pkgs/applications/misc/toggldesktop/default.nix
+++ b/pkgs/applications/misc/toggldesktop/default.nix
@@ -4,7 +4,7 @@
 
 let
   name = "toggldesktop-${version}";
-  version = "7.5.42";
+  version = "7.4.231";
 
   src = fetchzip {
     url = "https://github.com/toggl/toggldesktop/archive/v${version}.tar.gz";
