From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] peergos: 1.46.0 -> 1.50.0
Date: Tue, 29 Dec 2026 08:11:43 +0000
Message-ID: <608840.patch.b1ec401c5b00@nixpkgs.nixlore.dev>
In-Reply-To: <608840@nixpkgs.nixlore.dev>
References: <608840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608840/commits/b1ec401c5b0007cf9ce85761081962f06175ae0a
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8381c2559799590208aa49c679d7ef98e7587df)
---
 pkgs/by-name/pe/peergos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index eadbf511ccba..be7324cc7ff5 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "peergos";
-  version = "1.43.0";
+  version = "1.50.0";
 
   src = fetchFromGitHub {
     owner = "Peergos";
     repo = "web-ui";
     rev = "v${version}";
-    hash = "sha256-kZZ6h7x/3DpeB5tl44fARcXc0okbjOKONDhVx2IzHr0=";
+    hash = "sha256-DCigW7dQS/4Ok8HCF6K/RmMR8h2YVqXqjOo2g88teYM=";
     fetchSubmodules = true;
   };
 
