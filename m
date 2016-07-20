From: "Paul Hendry" <paul@pshendry.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] syncthing: 0.12.25 -> 0.13.4
Date: Wed, 20 Jul 2016 18:54:06 +0000
Message-ID: <17128.patch.c3efbb86088b@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/c3efbb86088b641c8f810b2df2cad8328d4a2b49
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Rename v0.12.25 package from 'syncthing' to 'syncthing012'
* Remove syncthing011
---
 pkgs/top-level/go-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 190f35d6b82f..964cdc9f2187 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -3722,7 +3722,7 @@ let
     sha256 = "094ksr2nlxhvxr58nbnzzk0prjskb21r86jmxqjr3rwg4rkwn6d4";
   };
 
-  syncthing = buildFromGitHub rec {
+  syncthing012 = buildFromGitHub rec {
     version = "0.12.25";
     rev = "v${version}";
     owner = "syncthing";
