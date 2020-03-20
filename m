From: "Manfred Endres" <2523575+Larusso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/tools/build-managers/gdub/default.nix
Date: Fri, 20 Mar 2020 10:31:16 +0000
Message-ID: <82989.patch.ca3db4d76c5d@nixpkgs.nixlore.dev>
In-Reply-To: <82989@nixpkgs.nixlore.dev>
References: <82989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82989/commits/ca3db4d76c5ded67ab7527cf0e21943d4e274e96
X-GitHub-Login: Larusso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/build-managers/gdub/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gdub/default.nix b/pkgs/development/tools/build-managers/gdub/default.nix
index 5124bd415a5c..e10a17ed3822 100644
--- a/pkgs/development/tools/build-managers/gdub/default.nix
+++ b/pkgs/development/tools/build-managers/gdub/default.nix
@@ -4,8 +4,6 @@ stdenv.mkDerivation rec {
   pname = "gdub";
   version = "0.2.0";
 
-  nativeBuildInputs = [ makeWrapper ];
-
   src = fetchFromGitHub {
     owner = "dougborg";
     repo = "gdub";
