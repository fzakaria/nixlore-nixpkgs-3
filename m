From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/qcad/default.nix
Date: Thu, 27 Feb 2020 21:33:24 +0000
Message-ID: <81209.patch.1e44e651e7b3@nixpkgs.nixlore.dev>
In-Reply-To: <81209@nixpkgs.nixlore.dev>
References: <81209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81209/commits/1e44e651e7b3cf8abe606a728c7bfdcd41daa3f4
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qcad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
index ce75722299b4..4f046e34b189 100644
--- a/pkgs/applications/misc/qcad/default.nix
+++ b/pkgs/applications/misc/qcad/default.nix
@@ -11,7 +11,7 @@
 
 mkDerivationWith stdenv.mkDerivation rec {
   pname = "qcad";
-  version = "v3.24.2.1";
+  version = "3.24.2.1";
 
   src = fetchFromGitHub {
     owner = "qcad";
