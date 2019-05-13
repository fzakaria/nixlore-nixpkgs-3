From: "Millian Poquet" <millian.poquet@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] simgrid: remove unneeded 'name' definition
Date: Mon, 13 May 2019 17:22:13 +0000
Message-ID: <61462.patch.13aa449bab53@nixpkgs.nixlore.dev>
In-Reply-To: <61462@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462/commits/13aa449bab532d6223a9e35841de7bb48a7d4cae
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/simgrid/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
index 5272e3d84185..554ef695a4ac 100644
--- a/pkgs/applications/science/misc/simgrid/default.nix
+++ b/pkgs/applications/science/misc/simgrid/default.nix
@@ -19,7 +19,6 @@ in
 stdenv.mkDerivation rec {
   pname = "simgrid";
   version = "3.22.2";
-  name = "${pname}-${version}";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
