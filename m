From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfive: 0-unstable-2026-10-16 -> 0-unstable-2026-12-17
Date: Sun, 20 Dec 2026 01:16:20 +0000
Message-ID: <604886.patch.a459bb6313b8@nixpkgs.nixlore.dev>
In-Reply-To: <604886@nixpkgs.nixlore.dev>
References: <604886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604886/commits/a459bb6313b866efc8689f2fb326b0aee309e7aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libfive/package.nix b/pkgs/by-name/li/libfive/package.nix
index 85126650fd95..273763e9d66b 100644
--- a/pkgs/by-name/li/libfive/package.nix
+++ b/pkgs/by-name/li/libfive/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation {
   pname = "libfive";
-  version = "0-unstable-2026-10-16";
+  version = "0-unstable-2026-12-17";
 
   src = fetchFromGitHub {
     owner = "libfive";
     repo = "libfive";
-    rev = "918387a9220dbac2f7ab32fb35e274c6794439cf";
-    hash = "sha256-3dQSbY/tvQpaJXCtC7cAGBP0nxW0RrVqDH75ZSEsvTY=";
+    rev = "ea5096faaa12a2953b4480ec94b1c8151e641212";
+    hash = "sha256-Zjx0cwWgtcsU3fesSRk32ubOJ0mPocd6tadY6ageX+w=";
   };
 
   nativeBuildInputs = [
