From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peergos: 1.45.0 -> 1.46.0
Date: Wed, 16 Dec 2026 09:10:43 +0000
Message-ID: <603117.patch.0a4dd3436425@nixpkgs.nixlore.dev>
In-Reply-To: <603117@nixpkgs.nixlore.dev>
References: <603117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603117/commits/0a4dd343642541e9cd2e5d1046c6210ba6bb6ba8
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peergos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index 473d488451c1..f6be0b7e1cc4 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "peergos";
-  version = "1.45.0";
+  version = "1.46.0";
 
   src = fetchFromGitHub {
     owner = "Peergos";
     repo = "web-ui";
     rev = "v${version}";
-    hash = "sha256-0rQa3nlQYYlxOB9uv135Mj9KEJhMHFLTUYNHP/zd7So=";
+    hash = "sha256-47Op9hpmekoCkGz+9Nx9XuNS1uJZq7VT3fF/reYummk=";
     fetchSubmodules = true;
   };
 
