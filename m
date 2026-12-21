From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] peergos: 1.46.0 -> 1.50.0
Date: Mon, 21 Dec 2026 08:45:33 +0000
Message-ID: <605389.patch.c8381c255979@nixpkgs.nixlore.dev>
In-Reply-To: <605389@nixpkgs.nixlore.dev>
References: <605389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605389/commits/c8381c2559799590208aa49c679d7ef98e7587df
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peergos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index f6be0b7e1cc4..6589d3a66aef 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "peergos";
-  version = "1.46.0";
+  version = "1.50.0";
 
   src = fetchFromGitHub {
     owner = "Peergos";
     repo = "web-ui";
     rev = "v${version}";
-    hash = "sha256-47Op9hpmekoCkGz+9Nx9XuNS1uJZq7VT3fF/reYummk=";
+    hash = "sha256-DCigW7dQS/4Ok8HCF6K/RmMR8h2YVqXqjOo2g88teYM=";
     fetchSubmodules = true;
   };
 
